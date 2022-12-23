select  
  ref_4.student_id3 as c0, 
  ref_7.student_id as c1, 
  ref_7.student_id as c2, 
  ref_5.student_id4 as c3, 
  ref_4.student_id as c4, 
  ref_7.student_id as c5, 
  subq_1.c22 as c6, 
  ref_6.student_id as c7
from 
  (select  
          45 as c0, 
          ref_3.student_id3 as c1, 
          (select student_id from students)
             as c2
        from 
          students3 as ref_0
            right join students as ref_1
              right join students as ref_2
                inner join students as ref_3
                on (ref_2.student_id3 = ref_3.student_id )
              on (ref_1.student_id >
-- 2058375451
 null)
            on (ref_2.student_id2 is NULL)
        where ref_1.student_id2 is NULL) as subq_0
    right join students as ref_4
          right join students3 as ref_5
              left join students as ref_6
              on (ref_5.student_id4 = ref_6.student_id )
            right join students as ref_7
            on (EXISTS (
                select  
                    ref_5.xxxxxxxx as c0, 
                    ref_8.student_id4 as c1
                  from 
                    students3 as ref_8
                  where ref_8.ttt is NULL))
          on (ref_5.xxxxxxxx ||
-- 34956713
 ref_7.student_id2)
        inner join students as ref_9
        on ((1=1))
      inner join students as ref_10
        inner join (select  
              (select student_id2 from students)
                 as c0, 
              ref_11.student_id4 as c1, 
              ref_11.ttt as c2, 
              ref_11.student_id4 as c3, 
              ref_11.xxxxxxxx as c4, 
              ref_11.ttt as c5, 
              ref_11.ttt as c6, 
              ref_11.xxxxxxxx as c7, 
              ref_11.student_id4 as c8, 
              ref_11.ttt as c9, 
              ref_11.ttt as c10, 
              ref_11.xxxxxxxx as c11, 
              ref_11.student_id4 as c12, 
              ref_11.xxxxxxxx as c13, 
              (select ttt from students3)
                 as c14, 
              ref_11.xxxxxxxx as c15, 
              ref_11.xxxxxxxx as c16, 
              ref_11.student_id4 as c17, 
              ref_11.xxxxxxxx as c18, 
              ref_11.xxxxxxxx as c19, 
              ref_11.ttt as c20, 
              ref_11.ttt as c21, 
              ref_11.ttt as c22, 
              ref_11.student_id4 as c23
            from 
              students3 as ref_11
            where ref_11.student_id4 /
-- 1351426360
 ref_11.student_id4) as subq_1
        on (subq_1.c14 MOD
-- 1999701161
 subq_1.c11)
      on ((select ttt from students3)
             ||
-- 65934396
 ref_4.student_id2)
    on ((1=1))
where ((subq_1.c4 is not NULL) 
    or ((case when ((subq_0.c1 is not NULL) 
              or (subq_0.c1 XOR
-- 496424175
 subq_1.c14)) 
            and ((((1<>1)) 
                or (ref_5.xxxxxxxx <
-- 1362407396
 (select ttt from students3)
                    )) 
              and ((subq_1.c2 !=
-- 474061759
 subq_1.c6) 
                and ((1=1)))) then ref_4.student_id2 else ref_4.student_id2 end
           ||
-- 863855284
 (select xxxxxxxx from students3)
          ) 
      and (VALUES
-- 928939951
(
          subq_1.c22) %
-- 498900178
 subq_1.c18))) 
  or (subq_0.c0 OR
-- 1741462701
 subq_1.c15)