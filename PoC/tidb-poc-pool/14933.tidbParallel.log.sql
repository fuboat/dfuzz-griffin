WITH 
jennifer_0 AS (select  
    ref_0.student_id4 as c0, 
    ref_0.ttt as c1, 
    ref_0.ttt as c2, 
    ref_0.student_id4 as c3, 
    case when ref_0.ttt AND
-- 661625290
 ref_0.student_id4 then ref_0.ttt else ref_0.ttt end
       as c4, 
    ref_0.xxxxxxxx as c5
  from 
    students3 as ref_0
  where ref_0.ttt =
-- 1855536242
 ref_0.ttt), 

jennifer_1 AS (select  
    subq_0.c1 as c0, 
    subq_0.c1 as c1, 
    subq_0.c0 as c2, 
    subq_0.c1 as c3
  from 
    (select  
          ref_1.student_id3 as c0, 
          ref_1.student_id2 as c1, 
          case when ref_1.student_id is not NULL then 66 else 66 end
             as c2
        from 
          students as ref_1
        where (1=1)) as subq_0
  where subq_0.c0 is not NULL)
select distinct 
    ref_3.c0 as c0, 
    ref_4.student_id3 as c1, 
    ref_3.c2 as c2
  from 
    students3 as ref_2
        left join jennifer_1 as ref_3
          left join students as ref_4
          on (null %
-- 397461481
 ref_3.c0)
        on (ref_2.student_id4 = ref_3.c0 )
      inner join students as ref_5
      on (left
-- 1759591334
(
            ref_2.ttt,
            ref_3.c3) ^
-- 2095255472
 VALUES
-- 648494676
(
            ref_2.xxxxxxxx))
  where ref_2.xxxxxxxx <=
-- 121101940
 ref_2.xxxxxxxx
