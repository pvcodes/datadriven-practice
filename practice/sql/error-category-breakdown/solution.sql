with norm_cte as (
  select
    case
      when lower(err_type) like '%memory%' then 'memory'
      when lower(err_type) like '%timeout%' then 'timeout'
      else 'other'
    end as error_category
   from err_tracks
)
select error_category, count(1) as track_count from norm_cte group by error_category;
