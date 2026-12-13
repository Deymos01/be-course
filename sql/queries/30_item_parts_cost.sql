-- 30. Стоимость сборки из базовых составляющих против собственной цены предмета.
-- Берутся предметы со строками в item_recipe, сборка раскрывается до базовых (тех, у кого
-- строк в item_recipe нет, свитки тоже), количества по пути перемножаются; diff = parts_cost - cost.
--
-- Колонки: name, cost, parts_cost, base_parts, diff
-- Порядок: diff по убыванию, при равенстве name по возрастанию
-- Строк:   77

WITH RECURSIVE tree AS (
    SELECT
        i.item_id AS root_id,
        i.name AS root_name,
        i.cost AS root_cost,
        i.item_id AS curr_id,
        1 AS qty_total
    FROM items i
    WHERE EXISTS (
        SELECT 1
        FROM item_recipe ir
        WHERE ir.item_id = i.item_id
    )

    UNION ALL

    SELECT
        t.root_id,
        t.root_name,
        t.root_cost,
        c.item_id AS curr_id,
        t.qty_total * ir.quantity AS qty_total
    FROM tree t
        JOIN item_recipe ir ON ir.item_id = t.curr_id
        JOIN items c ON c.item_id = ir.component_id
)
SELECT
    t.root_name AS name,
    t.root_cost AS cost,
    SUM(qty_total * leaf.cost) AS parts_cost,
    SUM(qty_total) AS base_parts,
    SUM(qty_total * leaf.cost) - t.root_cost AS diff
FROM tree t
    JOIN items leaf ON leaf.item_id = t.curr_id
WHERE NOT EXISTS (
    SELECT 1
    FROM item_recipe ir
    WHERE ir.item_id = t.curr_id
)
GROUP BY t.root_name, t.root_cost
ORDER BY diff DESC, name ASC;