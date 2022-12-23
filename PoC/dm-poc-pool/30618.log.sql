select  
  cast(nullif(subq_0.c1,
    subq_0.c2) as DOUBLE) as c0, 
  cast(coalesce(subq_0.c3,
    case when (1=1) then cast(null as DOUBLE) else cast(null as DOUBLE) end
      ) as DOUBLE) as c1
from 
  (select  
        ref_1.student_id as c0, 
        case when EXISTS (
            select  
                ref_1.student_id2 as c0, 
                ref_3.student_id as c1, 
                ref_3.student_id as c2, 
                ref_1.student_id2 as c3, 
                ref_3.student_id2 as c4, 
                (select student_id from students)
                   as c5
              from 
                students as ref_3
              where ((1<>1)) 
                and (((1=1)) 
                  or (ref_0.student_id is not NULL))) then ref_2.student_id else ref_2.student_id end
           as c1, 
        ref_2.student_id as c2, 
        (select student_id from students)
           as c3
      from 
        students as ref_0
          right join students as ref_1
            inner join students as ref_2
            on (ref_1.student_id = ref_2.student_id )
          on (ref_0.student_id = ref_2.student_id )
      where ref_1.student_id <=
-- 732840718
 (select student_id from students)
          ) as subq_0
where EXISTS (
  select  
      subq_0.c3 as c0, 
      subq_1.c1 as c1, 
      subq_0.c1 as c2, 
      subq_1.c2 as c3, 
      case when (select student_id from students)
             LIKE
-- 1848764488
 (select student_id2 from students)
             then subq_0.c1 else subq_0.c1 end
         as c4, 
      subq_0.c0 as c5, 
      subq_1.c1 as c6, 
      cast(nullif(cast(coalesce(subq_0.c2,
          cast(null as DOUBLE)) as DOUBLE),
        subq_0.c3) as DOUBLE) as c7, 
      subq_1.c2 as c8
    from 
      (select  
            subq_0.c0 as c0, 
            subq_0.c1 as c1, 
            subq_0.c1 as c2
          from 
            students as ref_4
          where ref_4.student_id2 LIKE
-- 656766367
 ref_4.student_id2) as subq_1
    where cast(coalesce(cast(null as TEXT),
        LEAST
-- 443778146
(
          cast(cast(null as TEXT) as TEXT),
          cast(subq_1.c2 as DOUBLE))) as TEXT) LIKE
-- 1133480685
 subq_0.c0)