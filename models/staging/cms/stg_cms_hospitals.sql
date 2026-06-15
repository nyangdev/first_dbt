-- 병원
select
    cast(provider_id as string) as provider_id,
    cast(hospital_name as string) as hospital_name,
    cast(city as string) as city,
    cast(state as string) as state,
    cast(zip_code as string) as zip_code,
    cast(county_name as string) as county_name,
    cast(hospital_type as string) as hospital_type,
    cast(hospital_ownership as string) as hospital_ownership,
    cast(emergency_services as string) as has_emergency_services,
    safe_cast(nullif(hospital_overall_rating, 'Not Available') as int64) as hospital_overall_rating
from {{ source('cms_medicare', 'hospital_general_info') }}
where provider_id is not null