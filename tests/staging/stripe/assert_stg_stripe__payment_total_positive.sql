select
    order_id,
    sum(payment_amount) as total_payment
from {{ ref('stg_stripe__payment') }}
group by 1
having sum(payment_amount) < 0