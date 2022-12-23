select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5
from 
  (select  
        ref_1.student_id2 as c0
      from 
        students3 as ref_0
          inner join students as ref_1
              inner join students as ref_2
              on (36 &
-- 946203277
 null)
            right join students as ref_3
                left join students3 as ref_4
                  right join students3 as ref_5
                  on (ref_5.student_id4 ||
-- 1501151446
 (select student_id4 from students3)
                        )
                on ((ref_4.student_id4 <
-- 948435492
 ref_5.xxxxxxxx) 
                    and ((1=1)))
              inner join students3 as ref_6
              on (ref_6.student_id4 is not NULL)
            on (((ref_5.student_id4 *
-- 763949151
 ref_3.student_id2) 
                  or (ref_3.student_id <=
-- 1334282987
 ref_3.student_id)) 
                or (ref_6.ttt <=
-- 901761793
 ref_3.student_id3))
          on (ref_0.ttt = ref_4.ttt )
      where ref_6.xxxxxxxx ||
-- 1034924874
 encode
-- 2004338687
(
          ref_4.xxxxxxxx,
          null)) as subq_0
where subq_0.c0 MOD
-- 561115944
 VALUES
-- 1441604287
(
    subq_0.c0)