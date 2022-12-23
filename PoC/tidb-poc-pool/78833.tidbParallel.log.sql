select  
  subq_0.c4 as c0, 
  subq_0.c1 as c1, 
  subq_0.c3 as c2
from 
  (select  
        ref_0.ttt as c0, 
        ref_1.student_id2 as c1, 
        ref_0.student_id4 as c2, 
        ref_1.student_id2 as c3, 
        ref_1.student_id2 as c4
      from 
        students3 as ref_0
          right join students as ref_1
          on (ref_1.student_id !=
-- 1900948532
 ref_0.ttt)
      where ref_0.xxxxxxxx OR
-- 574042597
 ref_0.xxxxxxxx) as subq_0
where EXISTS (
  select  
      ref_9.student_id3 as c0, 
      subq_0.c0 as c1, 
      ref_5.student_id4 as c2
    from 
      students3 as ref_2
          inner join students as ref_3
              left join students3 as ref_4
              on (((1=1)) 
                  or (((1=1)) 
                    and ((1<>1))))
            inner join students3 as ref_5
            on (ref_4.xxxxxxxx = ref_5.xxxxxxxx )
          on (ref_2.student_id4 = ref_3.student_id )
        right join students as ref_6
              right join students as ref_7
                inner join students3 as ref_8
                on (subq_0.c2 %
-- 2122257968
 ref_8.xxxxxxxx)
              on ((select ttt from students3)
                     &
-- 1447563476
 ref_6.student_id)
            right join students as ref_9
            on ((1<>1))
          right join students3 as ref_10
          on (ref_8.xxxxxxxx = ref_10.xxxxxxxx )
        on (ref_5.xxxxxxxx = ref_10.xxxxxxxx )
    where ref_3.student_id3 %
-- 1518630636
 VALUES
-- 705231242
(
        ref_10.xxxxxxxx))