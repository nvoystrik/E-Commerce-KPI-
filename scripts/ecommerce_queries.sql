--Динаміка продажів по місяцях та категоріях:
  --Запит дозволяє відстежити динаміку продажів за категоріями, побачити виручку з урахуванням знижок, а також виявити тенденції: піки та спади. 				
  SELECT
    DATE_TRUNC(order_date, MONTH) AS month,
    category,
    SUM(quantity) AS total_items_sold,
    round (SUM(price * quantity * (1 - discount)),1) AS total_revenue
FROM `my-1st-project-473406.projekt.voystrik`
GROUP BY  month,category
ORDER BY month,category
limit 10;

	--	Аналіз статусів доставки (Percentage of Delivery Statuses):
--Запит виводить відсоткове співвідношення кожного із статусів доставки від загальної кількості. Це допомагає у виявленні проблем в логістиці, помилок на сайті або якості маркетингу.
		with total_del as(select
delivery_status ,count(*) as total_delivery_status
FROM `my-1st-project-473406.projekt.voystrik`
group by delivery_status
order by total_delivery_status )
select  delivery_status,total_delivery_status, 
round(total_delivery_status/(select sum(total_delivery_status) from total_del)*100,2) as percentage_of_del
from total_del
limit 10;

--Пошук VIP-клієнтів (замовлення вище середнього):**
-- Запит розраховує вартість замовлень та знаходить користувачів, котрі зробили замовлення вище середнього у конкретній категорії. Це допомагає виявити потенційних VIP-клієнтів для таргетірованої реклами, а також зрозуміти їхні мотиви та патерни (які пристрої використовують, з яких регіонів, які товари комбінують).
		
SELECT 
    user_id,
    category,
    price * quantity * (1 - discount) AS order_value
FROM `my-1st-project-473406.projekt.voystrik`
WHERE price * quantity * (1 - discount) > (
    SELECT AVG(price * quantity * (1 - discount))
    FROM `my-1st-project-473406.projekt.voystrik`)
order by order_value desc
limit 10;"		
		
		
		
		
		
		
		
		
		
		
		
		
				
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
