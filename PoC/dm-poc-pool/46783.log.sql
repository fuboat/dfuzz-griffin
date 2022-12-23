select  
  ref_5.student_id2 as c0, 
  subq_0.c7 as c1, 
  subq_1.c0 as c2, 
  case when cast(coalesce(ref_1.student_id,
        ref_7.student_id) as DOUBLE) !=
-- 242588954
 ref_1.student_id then (select student_id from students)
       else (select student_id from students)
       end
     as c3, 
  ref_4.student_id2 as c4, 
  62 as c5, 
  subq_1.c0 as c6
from 
  students as ref_0
    inner join students as ref_1
              right join students as ref_2
              on (ref_1.student_id >=
-- 870305000
 (select student_id from students)
                    )
            inner join students as ref_3
            on (ref_3.student_id <
-- 1151297278
 ref_1.student_id)
          inner join students as ref_4
                inner join students as ref_5
                on ((1=1))
              right join students as ref_6
              on (ref_6.student_id =
-- 1779289672
 ref_4.student_id)
            inner join students as ref_7
              inner join students as ref_8
              on (ref_7.student_id2 is not NULL)
            on (ref_4.student_id LIKE
-- 1799560997
 ref_6.student_id2)
          on (((1<>1)) 
              or ((1=1)))
        inner join (select  
              ref_9.student_id2 as c0, 
              ref_9.student_id2 as c1, 
              ref_9.student_id2 as c2, 
              ref_9.student_id2 as c3, 
              ref_9.student_id2 as c4, 
              98 as c5, 
              ref_9.student_id as c6, 
              4 as c7, 
              ref_9.student_id2 as c8
            from 
              students as ref_9
            where ref_9.student_id <
-- 1151297278
 ref_9.student_id) as subq_0
        on (ref_3.student_id2 is not NULL)
      left join (select  
              ref_10.student_id2 as c0
            from 
              students as ref_10
            where (1=1)) as subq_1
        right join (select  
              ref_12.student_id2 as c0, 
              ref_13.student_id as c1, 
              ref_11.student_id2 as c2, 
              ref_11.student_id as c3, 
              ref_11.student_id2 as c4
            from 
              students as ref_11
                  left join students as ref_12
                  on (ref_12.student_id <>
-- 1000372555
 ref_11.student_id)
                left join students as ref_13
                on (ref_12.student_id <
-- 1151297278
 ref_13.student_id)
            where ((select student_id from students)
                   ==
-- 1916250774
 (select student_id from students)
                  ) 
              or (((select student_id from students)
                     is NULL) 
                or (ref_12.student_id >=
-- 870305000
 (select student_id from students)
                    ))) as subq_2
        on (((subq_2.c3 =
-- 1779289672
 subq_2.c3) 
              and (subq_2.c1 >=
-- 870305000
 subq_2.c1)) 
            and (((1=1)) 
              or (EXISTS (
                select  
                    ref_14.student_id as c0, 
                    ref_14.student_id2 as c1, 
                    subq_2.c1 as c2
                  from 
                    students as ref_14
                  where (subq_2.c1 !=
-- 242588954
 subq_2.c1) 
                    or ((1<>1))))))
      on (cast(null as TEXT) LIKE
-- 332238283
 ref_3.student_id)
    on (subq_1.c0 is not NULL)
where CONCAT
-- 1337434154
(
    cast(ref_3.student_id2 as TEXT),
    cast(ref_3.student_id as DOUBLE)) is not NULL