select 
orderid,
orderitemid,
productid,
quantity,
unitprice,
quantity * unitprice as total_price,
updated_at
from 
{{ source('landing','orderitems') }}