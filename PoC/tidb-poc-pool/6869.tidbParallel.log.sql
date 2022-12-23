WITH 
jennifer_0 AS (select  
    subq_1.c1 as c0, 
    (select student_id4 from students3)
       as c1, 
    subq_1.c2 as c2, 
    subq_1.c1 as c3, 
    47 as c4
  from 
    (select  
          subq_0.c25 as c0, 
          subq_0.c6 as c1, 
          subq_0.c3 as c2, 
          subq_0.c26 as c3
        from 
          (select  
                ref_0.student_id4 as c0, 
                ref_0.ttt as c1, 
                ref_0.xxxxxxxx as c2, 
                ref_0.student_id4 as c3, 
                ref_0.xxxxxxxx as c4, 
                (select student_id3 from students)
                   as c5, 
                ref_0.student_id4 as c6, 
                (select student_id from students)
                   as c7, 
                ref_0.xxxxxxxx as c8, 
                ref_0.xxxxxxxx as c9, 
                ref_0.ttt as c10, 
                ref_0.xxxxxxxx as c11, 
                ref_0.ttt as c12, 
                ref_0.xxxxxxxx as c13, 
                ref_0.student_id4 as c14, 
                ref_0.xxxxxxxx as c15, 
                ref_0.student_id4 as c16, 
                ref_0.ttt as c17, 
                ref_0.ttt as c18, 
                ref_0.ttt as c19, 
                ref_0.ttt as c20, 
                ref_0.student_id4 as c21, 
                ref_0.xxxxxxxx as c22, 
                ref_0.ttt as c23, 
                ref_0.ttt as c24, 
                ref_0.student_id4 as c25, 
                ref_0.ttt as c26, 
                ref_0.ttt as c27
              from 
                students3 as ref_0
              where EXISTS (
                select  
                    ref_0.xxxxxxxx as c0
                  from 
                    students3 as ref_1
                  where ref_0.xxxxxxxx OR
-- 1163874074
 ref_0.student_id4)) as subq_0
        where subq_0.c8 XOR
-- 1219438799
 subq_0.c21) as subq_1
  where coalesce(null,
      null) |
-- 60413201
 subq_1.c1)
select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1
  from 
    (select  
          DAYOFMONTH
-- 326752052
(
            ref_2.student_id3) as c0, 
          ref_7.xxxxxxxx as c1, 
          ref_2.student_id3 as c2, 
          ref_2.student_id2 as c3
        from 
          students as ref_2
                right join jennifer_0 as ref_3
                on ((select ttt from students3)
                       ||
-- 5056062
 (select xxxxxxxx from students3)
                      )
              left join students3 as ref_4
              on (ref_3.c3 = ref_4.student_id4 )
            inner join students3 as ref_5
                left join students as ref_6
                on ((1=1))
              inner join students3 as ref_7
                right join jennifer_0 as ref_8
                on (ref_7.xxxxxxxx ^
-- 1459384648
 ref_7.xxxxxxxx)
              on (ref_5.student_id4 is not NULL)
            on (ref_6.student_id *
-- 531253305
 ref_4.xxxxxxxx)
        where ref_8.c3 >
-- 1149782289
 ref_3.c3) as subq_2
  where subq_2.c1 %
-- 1702455147
 VALUES
-- 672181849
(
      subq_2.c1)
