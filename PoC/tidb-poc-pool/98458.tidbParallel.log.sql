select  
  subq_0.c4 as c0, 
  case when coalesce(subq_0.c2,
        subq_1.c3) >=
-- 1882987503
 subq_1.c3 then case when coalesce(subq_1.c2,
          ref_2.xxxxxxxx) OR
-- 1225775263
 ref_3.student_id then ref_0.student_id3 else ref_0.student_id3 end
       else case when coalesce(subq_1.c2,
          ref_2.xxxxxxxx) OR
-- 1225775263
 ref_3.student_id then ref_0.student_id3 else ref_0.student_id3 end
       end
     as c1, 
  ref_2.xxxxxxxx as c2, 
  ref_3.student_id as c3, 
  (select student_id4 from students3)
     as c4
from 
  students as ref_0
            inner join students as ref_1
            on ((null =
-- 387700989
 (select xxxxxxxx from students3)
                    ) 
                and ((select xxxxxxxx from students3)
                     >
-- 2043228135
 (select xxxxxxxx from students3)
                    ))
          left join students3 as ref_2
          on (38 is NULL)
        left join students as ref_3
          inner join students as ref_4
          on (ref_4.student_id is not NULL)
        on (ref_0.student_id2 is NULL)
      inner join (select  
            ref_5.student_id4 as c0, 
            ref_5.xxxxxxxx as c1, 
            ref_5.ttt as c2, 
            ref_5.student_id4 as c3, 
            ref_5.ttt as c4
          from 
            students3 as ref_5
          where (ref_5.student_id4 is not NULL) 
            and (ref_5.xxxxxxxx is NULL)) as subq_0
      on (subq_0.c0 ||
-- 1708660993
 subq_0.c0)
    left join (select  
          (select student_id4 from students3)
             as c0, 
          ref_6.ttt as c1, 
          ref_6.xxxxxxxx as c2, 
          ref_6.ttt as c3
        from 
          students3 as ref_6
            right join students as ref_7
            on (ref_7.student_id3 OR
-- 653338564
 ref_6.ttt)
        where (ref_6.xxxxxxxx |
-- 1312496221
 ref_7.student_id) 
          and (((ref_6.ttt <>
-- 1707132206
 ref_6.ttt) 
              and (EXISTS (
                select  
                    ref_8.student_id as c0, 
                    85 as c1
                  from 
                    students as ref_8
                  where ref_6.xxxxxxxx is not NULL))) 
            and (((select student_id2 from students)
                   is NULL) 
              or (ref_6.ttt !=
-- 98361895
 ref_6.ttt)))) as subq_1
    on (ref_2.student_id4 = subq_1.c0 )
where subq_0.c2 OR
-- 574042597
 VALUES
-- 1115471156
(
    subq_0.c0)