-- 29. Полное дерево сборки Guardian Greaves, Bloodthorn, Harpoon и Hurricane Pike.
-- Строка на каждый путь вниз, сам корень не выводится; lvl с 1, qty — quantity последнего
-- шага, qty_total — произведение quantity по пути, path — имена от корня через ' > '.
--
-- Колонки: root_item, lvl, component, qty, qty_total, path
-- Порядок: root_item по возрастанию, затем path по возрастанию
-- Строк:   34

WITH RECURSIVE tree AS (
    SELECT
        i.name AS root_item,
        i.item_id,
        i.name AS component,
        0 AS lvl,
        0 AS qty,
        1 AS qty_total,
        i.name AS path
    FROM items i
    WHERE i.name IN ('Guardian Greaves', 'Bloodthorn', 'Harpoon', 'Hurricane Pike')

    UNION ALL

    SELECT
        t.root_item,
        c.item_id,
        c.name,
        t.lvl + 1,
        ir.quantity,
        t.qty_total * ir.quantity,
        t.path || ' > ' || c.name
    FROM tree t
        JOIN item_recipe ir ON ir.item_id = t.item_id
        JOIN items c ON c.item_id = ir.component_id
)
SELECT
    root_item,
    lvl,
    component,
    qty,
    qty_total,
    path
FROM tree
WHERE lvl > 0
ORDER BY root_item, path;