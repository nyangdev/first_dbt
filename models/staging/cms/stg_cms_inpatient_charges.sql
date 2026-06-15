-- 입원청구비용
select
    cast(provider_id as string) as provider_id,
    cast(drg_definition as string) as drg_definition,
    cast(hospital_referral_region_description as string) as hospital_referral_region_description,
    cast(total_discharges as int64) as total_discharges,
    cast(average_covered_charges as numeric) as average_covered_charges,
    cast(average_total_payments as numeric) as average_total_payments,
    cast(average_medicare_payments as numeric) as average_medicare_payments
from {{ source('cms_medicare', 'inpatient_charges_2015') }}
where provider_id is not null
  and drg_definition is not null