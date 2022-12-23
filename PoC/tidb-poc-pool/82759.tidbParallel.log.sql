WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c6 as c1, 
    subq_0.c0 as c2, 
    subq_0.c6 as c3, 
    subq_0.c1 as c4, 
    subq_0.c2 as c5
  from 
    (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id as c5, 
          (select student_id4 from students3)
             as c6, 
          ref_0.student_id as c7
        from 
          students as ref_0
        where LEFT
-- 1632163438
(
            ref_0.student_id3,
            ref_0.student_id2) >=
-- 1702750723
 null) as subq_0
  where case when 48 is NULL then subq_0.c6 else subq_0.c6 end
       *
-- 1408492692
 subq_0.c4)
select  
    ref_1.student_id4 as c0
  from 
    students3 as ref_1
          inner join jennifer_0 as ref_2
          on (((1=1)) 
              or (((ref_1.xxxxxxxx is not NULL) 
                  or (ref_1.xxxxxxxx *
-- 1108400044
 ref_1.ttt)) 
                or (((1<>1)) 
                  and ((1=1)))))
        inner join (select  
              23 as c0
            from 
              jennifer_0 as ref_3
            where (ref_3.c3 is NULL) 
              and (((1<>1)) 
                and (ref_3.c1 <
-- 1016536753
 null))) as subq_1
        on (ref_1.xxxxxxxx =
-- 1883016110
 ref_1.xxxxxxxx)
      inner join students3 as ref_4
          inner join students as ref_5
          on (ref_4.ttt ||
-- 760207767
 ref_4.xxxxxxxx)
        right join students as ref_6
          right join students3 as ref_7
          on (ref_6.student_id2 <>
-- 197629923
 ref_7.student_id4)
        on ((ref_7.xxxxxxxx OR
-- 1722900352
 ref_7.xxxxxxxx) 
            or (ref_5.student_id MOD
-- 1392042210
 ref_7.student_id4))
      on ((1<>1))
  where ref_4.xxxxxxxx <>
-- 2126558185
 VALUES
-- 323791664
(
      ref_4.xxxxxxxx)
