select  
  subq_0.c0 as c0, 
  ref_2.student_id as c1, 
  ref_2.student_id as c2, 
  ref_2.student_id2 as c3, 
  case when (EXISTS (
        select  
            ref_7.student_id2 as c0, 
            (select student_id2 from students)
               as c1, 
            ref_3.student_id as c2, 
            ref_6.xxxxxxxx as c3
          from 
            students as ref_4
                right join students3 as ref_5
                on ((ref_5.ttt AND
-- 840791588
 ref_4.student_id2) 
                    and ((((1<>1)) 
                        and (ref_5.ttt *
-- 329711190
 ref_5.xxxxxxxx)) 
                      or (ref_5.ttt >
-- 1117248527
 ref_5.ttt)))
              left join students3 as ref_6
                  left join students as ref_7
                  on (((1<>1)) 
                      and (null !=
-- 1930325509
 ref_2.student_id3))
                left join students as ref_8
                on (ref_7.student_id = ref_8.student_id )
              on (ref_4.student_id = ref_6.student_id4 )
          where ref_3.student_id2 <>
-- 777959587
 ref_4.student_id)) 
      or (case when ((select ttt from students3)
                 <>
-- 1245041636
 subq_0.c0) 
            or (subq_0.c0 <=
-- 648774058
 subq_0.c0) then (select ttt from students3)
             else (select ttt from students3)
             end
           XOR
-- 1893360808
 (select ttt from students3)
          ) then (select student_id2 from students)
       else (select student_id2 from students)
       end
     as c4, 
  subq_0.c0 as c5, 
  ref_1.student_id as c6, 
  subq_0.c0 as c7, 
  BIN_TO_UUID
-- 980934033
(
    round
-- 846959080
(
      subq_0.c0,
      ref_3.student_id),
    ref_1.student_id) as c8, 
  coalesce(ref_3.student_id2,
    ref_1.student_id) as c9, 
  subq_0.c0 as c10, 
  ref_3.student_id as c11, 
  46 as c12, 
  ref_3.student_id as c13, 
  ref_1.student_id as c14, 
  ref_2.student_id2 as c15, 
  subq_0.c0 as c16
from 
  (select  
            ref_0.xxxxxxxx as c0
          from 
            students3 as ref_0
          where (1<>1)) as subq_0
      left join students as ref_1
        right join students as ref_2
        on (ref_1.student_id2 is not NULL)
      on (ref_2.student_id is NULL)
    inner join students as ref_3
    on (ref_2.student_id2 = ref_3.student_id )
where ref_3.student_id2 ^
-- 2025270015
 VALUES
-- 1677918487
(
    subq_0.c0)