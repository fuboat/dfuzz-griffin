WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c2 as c1, 
    case when (select xxxxxxxx from students3)
           AND
-- 31308902
 (select xxxxxxxx from students3)
           then nullif(subq_0.c1,
        subq_0.c0) else nullif(subq_0.c1,
        subq_0.c0) end
       as c2, 
    case when ((subq_0.c1 is NULL) 
          and (null <>
-- 937370163
 subq_0.c2)) 
        or (subq_0.c0 ^
-- 773319847
 subq_0.c0) then subq_0.c1 else subq_0.c1 end
       as c3
  from 
    (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id3 as c1, 
          (select student_id3 from students)
             as c2
        from 
          students as ref_0
        where case when (null <>
-- 937370163
 (select student_id from students)
                  ) 
              and (null *
-- 378409503
 ref_0.student_id2) then null else null end
             OR
-- 1051858969
 ref_0.student_id) as subq_0
  where subq_0.c1 %
-- 749241873
 null)
select  
    subq_1.c1 as c0
  from 
    (select  
          ref_4.student_id4 as c0, 
          ref_2.student_id as c1, 
          ref_4.student_id4 as c2, 
          ref_3.student_id as c3, 
          ref_2.student_id as c4
        from 
          students3 as ref_1
                right join students as ref_2
                on (ref_1.xxxxxxxx *
-- 2147469841
 ref_1.ttt)
              inner join students as ref_3
              on ((1=1))
            left join students3 as ref_4
            on (ref_4.student_id4 LIKE
-- 1722060049
 ref_1.xxxxxxxx)
        where ref_2.student_id3 is not NULL) as subq_1
  where subq_1.c0 XOR
-- 1584710873
 case when subq_1.c4 XOR
-- 471990783
 subq_1.c1 then coalesce(ELT
-- 1143849810
(
          subq_1.c0,
          VALUES
-- 103827878
(
            subq_1.c4)),
        (select xxxxxxxx from students3)
          ) else coalesce(ELT
-- 1143849810
(
          subq_1.c0,
          VALUES
-- 103827878
(
            subq_1.c4)),
        (select xxxxxxxx from students3)
          ) end
      
