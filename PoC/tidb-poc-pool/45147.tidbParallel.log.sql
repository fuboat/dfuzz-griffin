WITH 
jennifer_0 AS (select  
    subq_1.c3 as c0, 
    subq_1.c2 as c1, 
    subq_1.c6 as c2, 
    subq_0.c2 as c3, 
    subq_0.c0 as c4, 
    subq_0.c2 as c5, 
    subq_1.c2 as c6, 
    subq_0.c0 as c7, 
    subq_1.c9 as c8, 
    subq_0.c2 as c9, 
    subq_1.c3 as c10, 
    subq_1.c6 as c11, 
    subq_1.c5 as c12
  from 
    (select  
            ref_0.xxxxxxxx as c0, 
            ref_0.student_id4 as c1, 
            ref_0.student_id4 as c2
          from 
            students3 as ref_0
          where ref_0.student_id4 ^
-- 1388391521
 ref_0.ttt) as subq_0
      inner join (select  
            ref_1.ttt as c0, 
            ref_1.xxxxxxxx as c1, 
            ref_1.xxxxxxxx as c2, 
            ref_1.ttt as c3, 
            ref_1.xxxxxxxx as c4, 
            ref_1.student_id4 as c5, 
            46 as c6, 
            ref_1.student_id4 as c7, 
            70 as c8, 
            ref_1.xxxxxxxx as c9
          from 
            students3 as ref_1
          where null >
-- 846942590
 ref_1.xxxxxxxx) as subq_1
      on (subq_0.c2 = subq_1.c5 )
  where subq_0.c2 <=
-- 1470503465
 subq_1.c0)
select  
    subq_2.c18 as c0, 
    subq_2.c22 as c1, 
    subq_2.c7 as c2, 
    subq_2.c8 as c3, 
    subq_2.c15 as c4
  from 
    (select  
          ref_3.c3 as c0, 
          ref_4.c5 as c1, 
          ref_2.student_id2 as c2, 
          ref_3.c6 as c3, 
          ref_4.c4 as c4, 
          ref_3.c12 as c5, 
          ref_4.c8 as c6, 
          ref_3.c2 as c7, 
          ref_3.c9 as c8, 
          ref_2.student_id3 as c9, 
          case when ref_4.c1 &
-- 1469348094
 ref_3.c9 then ref_3.c5 else ref_3.c5 end
             as c10, 
          ref_2.student_id as c11, 
          case when ref_2.student_id is NULL then 42 else 42 end
             as c12, 
          ref_2.student_id as c13, 
          ref_2.student_id3 as c14, 
          ref_4.c9 as c15, 
          ref_4.c6 as c16, 
          ref_4.c2 as c17, 
          ref_2.student_id2 as c18, 
          ref_3.c11 as c19, 
          ref_3.c5 as c20, 
          ref_2.student_id2 as c21, 
          ref_4.c12 as c22, 
          ref_4.c8 as c23
        from 
          students as ref_2
              right join jennifer_0 as ref_3
              on (ref_3.c8 AND
-- 31308902
 ref_3.c0)
            left join jennifer_0 as ref_4
            on ((1=1))
        where ref_4.c0 |
-- 1021784812
 ref_4.c11) as subq_2
  where case when (1=1) then subq_2.c2 else subq_2.c2 end
       <
-- 1172755590
 nullif(VALUES
-- 925357509
(
        subq_2.c17),
      case when (1<>1) then (select ttt from students3)
           else (select ttt from students3)
           end
        )
