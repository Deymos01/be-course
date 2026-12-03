-- 12. Сборные предметы внутри сборных предметов.
-- Пары «предмет — непосредственный компонент», где компонент сам встречается
-- в item_recipe.item_id; каждая пара один раз, component_cost — цена штуки.
--
-- Колонки: item_name, component_name, quantity, component_cost
-- Порядок: item_name по возрастанию, внутри предмета component_name по возрастанию
-- Строк:   36

SELECT i.name AS item_name, c.name AS component_name, ir.quantity, c.cost AS component_cost
FROM items i
    JOIN item_recipe ir ON ir.item_id = i.item_id
    JOIN items c ON ir.component_id = c.item_id
WHERE EXISTS (
    SELECT 1
    FROM item_recipe sub
    WHERE sub.item_id = c.item_id
)
ORDER BY i.name, c.name;