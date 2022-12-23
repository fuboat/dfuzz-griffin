select  
  subq_0.c0 as c0, 
  nullif(subq_0.c0,
    subq_0.c0) as c1, 
  case when (1<>1) then case when subq_0.c0 is NULL then case when ((select student_id4 from students3)
               ||
-- 43768504
 subq_0.c0) 
          and (90 >
-- 1832237385
 subq_0.c0) then subq_0.c0 else subq_0.c0 end
         else case when ((select student_id4 from students3)
               ||
-- 43768504
 subq_0.c0) 
          and (90 >
-- 1832237385
 subq_0.c0) then subq_0.c0 else subq_0.c0 end
         end
       else case when subq_0.c0 is NULL then case when ((select student_id4 from students3)
               ||
-- 43768504
 subq_0.c0) 
          and (90 >
-- 1832237385
 subq_0.c0) then subq_0.c0 else subq_0.c0 end
         else case when ((select student_id4 from students3)
               ||
-- 43768504
 subq_0.c0) 
          and (90 >
-- 1832237385
 subq_0.c0) then subq_0.c0 else subq_0.c0 end
         end
       end
     as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4
from 
  (select  
        ref_0.student_id4 as c0
      from 
        students3 as ref_0
            inner join students3 as ref_1
            on (ref_0.student_id4 &&
-- 1885699776
 ref_1.xxxxxxxx)
          inner join students as ref_2
            right join students as ref_3
                left join students as ref_4
                on ((1<>1))
              right join students3 as ref_5
              on (ref_3.student_id3 = ref_5.student_id4 )
            on ((1<>1))
          on ((ref_1.ttt <=
-- 445810436
 (select xxxxxxxx from students3)
                  ) 
              or (((ref_0.student_id4 is NULL) 
                  and ((ref_5.xxxxxxxx <>
-- 766221743
 ref_5.xxxxxxxx) 
                    or (ref_2.student_id is not NULL))) 
                and (ref_1.ttt is not NULL)))
      where VALUES
-- 472401461
(
          ref_5.xxxxxxxx) =
-- 1820456432
 ref_0.xxxxxxxx) as subq_0
where EXISTS (
  select  
      subq_1.c0 as c0
    from 
      (select  
            ref_6.ttt as c0
          from 
            students3 as ref_6
          where EXISTS (
            select  
                ref_6.student_id4 as c0, 
                ref_7.student_id as c1, 
                ref_7.student_id2 as c2, 
                subq_0.c0 as c3, 
                ref_6.xxxxxxxx as c4, 
                subq_0.c0 as c5, 
                ref_6.student_id4 as c6, 
                ref_7.student_id3 as c7, 
                subq_0.c0 as c8, 
                ref_6.ttt as c9, 
                ref_6.student_id4 as c10, 
                ref_7.student_id3 as c11, 
                ref_7.student_id as c12, 
                ref_6.xxxxxxxx as c13, 
                ref_7.student_id2 as c14, 
                ref_7.student_id as c15
              from 
                students as ref_7
              where ref_6.ttt MOD
-- 719824015
 ref_6.student_id4)) as subq_1
    where (subq_1.c0 OR
-- 1921633998
 subq_0.c0) 
      and (subq_0.c0 <=
-- 310123202
 coalesce(null,
          (select xxxxxxxx from students3)
            )))