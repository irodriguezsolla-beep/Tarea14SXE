select id, name, is_company, parent_id, email
from res_partner
where name = 'Gemini Furniture' or parent_id =(
    select id
    from res_partner
    where name = 'Gemini Furniture' and  is_company = TRUE
    limit 1
    )