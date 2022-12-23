select  
  subq_0.c5 as c0, 
  subq_0.c3 as c1, 
  subq_1.c9 as c2, 
  subq_0.c6 as c3, 
  ref_5.student_id2 as c4, 
  ref_4.student_id3 as c5, 
  coalesce(ref_8.ttt,
    subq_1.c5) as c6
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.ttt as c1, 
            ref_0.xxxxxxxx as c2, 
            ref_0.student_id4 as c3, 
            ref_0.xxxxxxxx as c4, 
            ref_0.student_id4 as c5, 
            ref_0.xxxxxxxx as c6, 
            ref_0.student_id4 as c7
          from 
            students3 as ref_0
          where EXISTS (
            select  
                ref_0.xxxxxxxx as c0
              from 
                students as ref_1
              where ref_0.xxxxxxxx !=
-- 1315634022
 ref_0.xxxxxxxx)) as subq_0
      left join students as ref_2
          right join students3 as ref_3
          on ((ref_3.xxxxxxxx LIKE
-- 733053144
 ref_3.ttt) 
              and (ref_2.student_id /
-- 1605894428
 ref_3.student_id4))
        left join students as ref_4
              left join students as ref_5
              on (ref_4.student_id2 = ref_5.student_id )
            inner join students as ref_6
              inner join students as ref_7
              on (ref_7.student_id3 AND
-- 31308902
 (select xxxxxxxx from students3)
                    )
            on ((null AND
-- 1583571043
 (select ttt from students3)
                    ) 
                or (ref_5.student_id >
-- 292218004
 (select ttt from students3)
                    ))
          inner join students3 as ref_8
            inner join students3 as ref_9
            on (((1<>1)) 
                or (ref_8.xxxxxxxx ||
-- 292423943
 ref_9.student_id4))
          on (ref_9.xxxxxxxx <>
-- 1057467587
 ref_9.xxxxxxxx)
        on (ref_7.student_id2 >=
-- 1908518808
 ref_9.ttt)
      on ((1<>1))
    left join (select  
          ref_10.xxxxxxxx as c0, 
          ref_10.ttt as c1, 
          ref_10.xxxxxxxx as c2, 
          ref_10.ttt as c3, 
          ref_10.ttt as c4, 
          ref_10.ttt as c5, 
          ref_10.xxxxxxxx as c6, 
          23 as c7, 
          ref_10.xxxxxxxx as c8, 
          ref_10.xxxxxxxx as c9, 
          ref_10.xxxxxxxx as c10, 
          (select student_id from students)
             as c11, 
          ref_10.ttt as c12, 
          ref_10.ttt as c13, 
          ref_10.ttt as c14, 
          ref_10.xxxxxxxx as c15, 
          ref_10.student_id4 as c16, 
          ref_10.ttt as c17
        from 
          students3 as ref_10
        where 98 is NULL) as subq_1
    on ((1<>1))
where (ref_9.student_id4 >=
-- 1781999754
 subq_1.c0) 
  or (case when subq_0.c5 <
-- 243268139
 subq_1.c14 then subq_1.c1 else subq_1.c1 end
       XOR
-- 2037770478
 VALUES
-- 332682669
(
      subq_1.c10))