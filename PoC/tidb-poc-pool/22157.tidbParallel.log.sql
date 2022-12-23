select  
  (select ttt from students3)
     as c0, 
  ref_4.student_id2 as c1, 
  subq_1.c4 as c2
from 
  (select  
            ref_1.xxxxxxxx as c0, 
            ref_2.student_id3 as c1, 
            ref_0.student_id2 as c2, 
            ref_3.xxxxxxxx as c3, 
            67 as c4, 
            ref_1.xxxxxxxx as c5, 
            ref_2.student_id3 as c6, 
            ref_0.student_id2 as c7, 
            9 as c8, 
            ref_3.xxxxxxxx as c9, 
            24 as c10, 
            ref_0.student_id as c11, 
            ref_3.ttt as c12, 
            ref_1.ttt as c13, 
            ref_1.student_id4 as c14, 
            ref_3.student_id4 as c15, 
            ref_0.student_id2 as c16, 
            ref_1.student_id4 as c17, 
            ref_3.xxxxxxxx as c18, 
            ref_3.xxxxxxxx as c19, 
            ref_0.student_id as c20, 
            ref_2.student_id as c21, 
            24 as c22, 
            ref_0.student_id as c23, 
            ref_1.student_id4 as c24, 
            ref_0.student_id as c25, 
            ref_2.student_id2 as c26, 
            ref_0.student_id2 as c27, 
            ref_0.student_id as c28, 
            ref_1.ttt as c29, 
            ref_1.ttt as c30, 
            ref_0.student_id as c31, 
            ref_1.xxxxxxxx as c32, 
            ref_3.ttt as c33
          from 
            students as ref_0
                  left join students3 as ref_1
                  on (ref_1.ttt &&
-- 510314683
 ref_0.student_id2)
                inner join students as ref_2
                on ((ref_1.xxxxxxxx ^
-- 704601855
 (select student_id from students)
                        ) 
                    and ((ref_1.xxxxxxxx ||
-- 42783991
 null) 
                      and (ref_2.student_id2 >=
-- 713726734
 ref_1.xxxxxxxx)))
              right join students3 as ref_3
              on (ref_1.ttt &&
-- 510314683
 ref_1.student_id4)
          where ref_1.xxxxxxxx >
-- 1970420178
 ref_0.student_id3) as subq_0
      inner join students as ref_4
      on (((1<>1)) 
          or (subq_0.c9 |
-- 1061723147
 subq_0.c29))
    right join (select  
          ref_6.student_id as c0, 
          ref_5.student_id as c1, 
          ref_6.student_id2 as c2, 
          ref_7.student_id2 as c3, 
          49 as c4
        from 
          students as ref_5
                left join students as ref_6
                  inner join students as ref_7
                  on ((1=1))
                on ((select ttt from students3)
                       OR
-- 1482070158
 null)
              left join students3 as ref_8
              on (ref_8.ttt <=
-- 778451002
 null)
            inner join students as ref_9
            on (ref_8.ttt <=
-- 778451002
 ref_8.xxxxxxxx)
        where ref_8.ttt &&
-- 695206560
 ref_8.xxxxxxxx) as subq_1
    on ((ref_4.student_id2 MOD
-- 861646919
 subq_0.c4) 
        and ((subq_0.c13 !=
-- 1465865002
 subq_0.c18) 
          or ((1<>1))))
where case when (1<>1) then VALUES
-- 793445676
(
      subq_0.c3) else VALUES
-- 793445676
(
      subq_0.c3) end
     &
-- 944795869
 subq_0.c6