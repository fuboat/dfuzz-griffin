select  
  subq_1.c3 as c0, 
  ref_0.student_id as c1, 
  ref_0.student_id2 as c2, 
  ref_0.student_id2 as c3, 
  ref_0.student_id2 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  19 as c8, 
  26 as c9, 
  subq_0.c0 as c10
from 
  students as ref_0
    inner join (select  
            ref_1.student_id4 as c0
          from 
            students3 as ref_1
          where (ref_1.xxxxxxxx <>
-- 1823089412
 (select ttt from students3)
                ) 
            or (EXISTS (
              select  
                  ref_1.student_id4 as c0, 
                  ref_1.ttt as c1, 
                  ref_2.student_id4 as c2, 
                  ref_2.student_id4 as c3, 
                  ref_2.ttt as c4, 
                  ref_1.ttt as c5, 
                  ref_2.xxxxxxxx as c6, 
                  ref_2.xxxxxxxx as c7, 
                  ref_1.xxxxxxxx as c8, 
                  ref_2.ttt as c9, 
                  ref_2.xxxxxxxx as c10, 
                  ref_2.ttt as c11, 
                  ref_1.student_id4 as c12, 
                  ref_2.ttt as c13, 
                  ref_1.xxxxxxxx as c14, 
                  ref_1.ttt as c15, 
                  ref_2.xxxxxxxx as c16, 
                  ref_1.xxxxxxxx as c17, 
                  ref_1.xxxxxxxx as c18, 
                  ref_1.ttt as c19, 
                  (select student_id3 from students)
                     as c20, 
                  ref_2.xxxxxxxx as c21, 
                  ref_2.ttt as c22, 
                  ref_1.xxxxxxxx as c23, 
                  ref_1.student_id4 as c24, 
                  ref_1.xxxxxxxx as c25, 
                  ref_1.student_id4 as c26, 
                  ref_2.xxxxxxxx as c27, 
                  ref_1.ttt as c28, 
                  ref_1.xxxxxxxx as c29
                from 
                  students3 as ref_2
                where ref_2.xxxxxxxx is NULL))) as subq_0
      left join (select  
            ref_3.student_id as c0, 
            ref_4.student_id as c1, 
            ref_4.student_id3 as c2, 
            ref_3.student_id3 as c3
          from 
            students as ref_3
              left join students as ref_4
              on (ref_4.student_id XOR
-- 1001089438
 ref_4.student_id2)
          where null AND
-- 669908538
 null) as subq_1
      on (case when (select ttt from students3)
                 <=
-- 1977648522
 (select xxxxxxxx from students3)
                 then null else null end
             &
-- 317097467
 null)
    on ((EXISTS (
          select  
              subq_1.c2 as c0, 
              subq_0.c0 as c1, 
              ref_0.student_id2 as c2, 
              subq_1.c3 as c3, 
              ref_5.student_id as c4, 
              subq_0.c0 as c5, 
              ref_5.student_id2 as c6, 
              ref_0.student_id3 as c7, 
              (select student_id from students)
                 as c8, 
              subq_1.c1 as c9, 
              ref_0.student_id3 as c10
            from 
              students as ref_5
            where (select xxxxxxxx from students3)
                 <>
-- 1823089412
 null)) 
        or (null <
-- 1450573622
 case when null >
-- 1411154259
 (select xxxxxxxx from students3)
                 then null else null end
            ))
where case when ref_0.student_id OR
-- 1051858969
 (select ttt from students3)
         then null else null end
     *
-- 2142757034
 char_length
-- 625017223
(
    case when ((select xxxxxxxx from students3)
             =
-- 570073850
 ref_0.student_id) 
        or (nullif((select xxxxxxxx from students3)
              ,
            (select xxxxxxxx from students3)
              ) <>
-- 1057467587
 VALUES
-- 1851329519
(
            ref_0.student_id3)) then case when subq_1.c3 is not NULL then nullif(case when (1=1) then null else null end
            ,
          null) else nullif(case when (1=1) then null else null end
            ,
          null) end
         else case when subq_1.c3 is not NULL then nullif(case when (1=1) then null else null end
            ,
          null) else nullif(case when (1=1) then null else null end
            ,
          null) end
         end
      )