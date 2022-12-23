select  
  ref_9.student_id as c0
from 
  (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id2 as c3, 
                ref_0.student_id3 as c4
              from 
                students as ref_0
              where ((1=1)) 
                or ((1=1))) as subq_0
          right join students as ref_1
          on (((1<>1)) 
              and (subq_0.c0 =
-- 573401868
 null))
        left join students as ref_2
        on ((1=1))
      inner join students3 as ref_3
      on (((1<>1)) 
          or ((select xxxxxxxx from students3)
               >
-- 370751884
 ref_3.ttt))
    left join students3 as ref_4
          left join students as ref_5
          on (ref_4.student_id4 = ref_5.student_id )
        inner join students as ref_6
              right join students3 as ref_7
              on (ref_6.student_id3 is not NULL)
            left join students3 as ref_8
              left join students as ref_9
              on (ref_9.student_id2 is not NULL)
            on (ref_7.xxxxxxxx = ref_8.xxxxxxxx )
          right join students as ref_10
            right join students as ref_11
              inner join students3 as ref_12
              on (ref_12.ttt !=
-- 910045329
 ref_12.ttt)
            on (ref_10.student_id3 = ref_12.student_id4 )
          on ((ref_8.student_id4 AND
-- 1429696174
 ref_7.xxxxxxxx) 
              and ((select student_id4 from students3)
                   ^
-- 1538545323
 ref_8.xxxxxxxx))
        on (ref_5.student_id = ref_10.student_id )
      inner join (select  
            ref_13.xxxxxxxx as c0, 
            ref_13.ttt as c1, 
            ref_13.ttt as c2
          from 
            students3 as ref_13
          where EXISTS (
            select  
                ref_13.ttt as c0, 
                ref_13.ttt as c1, 
                ref_14.student_id3 as c2, 
                ref_14.student_id2 as c3, 
                ref_13.student_id4 as c4, 
                ref_14.student_id3 as c5, 
                (select student_id from students)
                   as c6, 
                (select student_id2 from students)
                   as c7, 
                ref_14.student_id2 as c8, 
                ref_14.student_id as c9, 
                ref_14.student_id3 as c10, 
                ref_13.xxxxxxxx as c11, 
                ref_14.student_id as c12, 
                ref_13.xxxxxxxx as c13, 
                ref_13.xxxxxxxx as c14, 
                ref_13.student_id4 as c15
              from 
                students as ref_14
              where (1<>1))) as subq_1
      on ((ref_4.student_id4 is not NULL) 
          and ((ref_6.student_id AND
-- 60308425
 ref_12.ttt) 
            and (ref_7.xxxxxxxx >=
-- 1915554257
 subq_1.c2)))
    on (ref_12.xxxxxxxx <>
-- 1498003476
 VALUES
-- 472401461
(
          ref_7.ttt))
where case when case when case when null ^
-- 1571667694
 null then ref_8.ttt else ref_8.ttt end
             <
-- 1410151948
 ref_12.ttt then ref_3.ttt else ref_3.ttt end
         is NULL then subq_0.c0 else subq_0.c0 end
     <=
-- 1959367596
 ref_8.ttt