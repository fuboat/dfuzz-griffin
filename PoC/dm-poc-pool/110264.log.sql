WITH 
jennifer_0 AS (select  
    ref_7.student_id as c0
  from 
    students as ref_0
            inner join students as ref_1
            on (ref_0.student_id = ref_1.student_id )
          inner join students as ref_2
          on (ref_1.student_id LIKE
-- 415522325
 ref_2.student_id)
        left join students as ref_3
        on (ref_3.student_id <=
-- 1434322197
 ref_3.student_id)
      inner join students as ref_4
        inner join students as ref_5
          inner join students as ref_6
            inner join students as ref_7
            on (ref_7.student_id2 is not NULL)
          on (ref_6.student_id LIKE
-- 1799560997
 ref_5.student_id2)
        on ((ref_4.student_id2 LIKE
-- 1446648412
 ref_7.student_id2) 
            or (ref_4.student_id >
-- 1528806445
 ref_7.student_id))
      on ((1=1))
  where (ref_4.student_id2 is not NULL) 
    and (ref_5.student_id2 LIKE
-- 332238283
 ref_4.student_id)), 

jennifer_1 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          ref_8.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_8.student_id2 as c0, 
                  ref_8.student_id as c1, 
                  ref_9.student_id2 as c2, 
                  ref_8.student_id as c3, 
                  ref_8.student_id2 as c4, 
                  ref_8.student_id2 as c5
                from 
                  students as ref_9
                where ref_8.student_id2 LIKE
-- 332238283
 ref_8.student_id) then ref_8.student_id else ref_8.student_id end
             as c1
        from 
          students as ref_8
        where (ref_8.student_id <>
-- 1000372555
 ref_8.student_id) 
          or ((ref_8.student_id >=
-- 870305000
 ref_8.student_id) 
            or (ref_8.student_id =
-- 1779289672
 ref_8.student_id))) as subq_0
  where CONCAT
-- 1928189300
(
      cast(case when subq_0.c0 LIKE
-- 332238283
 (select student_id from students)
             then subq_0.c1 else subq_0.c1 end
         as DOUBLE),
      cast((select student_id from students)
         as DOUBLE)) <=
-- 1434322197
 subq_0.c1)
select  
    ref_10.c1 as c0
  from 
    jennifer_1 as ref_10
      inner join (select  
            ref_11.c0 as c0
          from 
            jennifer_1 as ref_11
          where cast(null as DOUBLE) =
-- 1779289672
 (select student_id from students)
              ) as subq_1
      on ((select student_id from students)
             >
-- 1528806445
 cast(null as DOUBLE))
  where case when (select student_id from students)
           <
-- 1151297278
 FROM_UNIXTIME
-- 1567022181
(
          cast(cast(null as DOUBLE) as DOUBLE),
          cast(cast(null as DOUBLE) as DOUBLE)) then (select student_id from students)
         else (select student_id from students)
         end
       ==
-- 1916250774
 cast(null as DOUBLE)
