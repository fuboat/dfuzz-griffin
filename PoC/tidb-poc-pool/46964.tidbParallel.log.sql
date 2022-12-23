WITH 
jennifer_0 AS (select  
    case when (case when ref_0.student_id3 is not NULL then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             &
-- 855636226
 (select ttt from students3)
            ) 
        and (null MOD
-- 1874799051
 (select xxxxxxxx from students3)
            ) then ref_0.student_id else ref_0.student_id end
       as c0, 
    ref_0.student_id2 as c1, 
    89 as c2, 
    ref_0.student_id3 as c3
  from 
    students as ref_0
  where ref_0.student_id3 is not NULL), 

jennifer_1 AS (select  
    subq_0.c4 as c0
  from 
    (select  
          ref_1.ttt as c0, 
          ref_1.student_id4 as c1, 
          ref_1.xxxxxxxx as c2, 
          QUARTER
-- 1645803002
(
            42) as c3, 
          ref_1.student_id4 as c4, 
          ref_1.xxxxxxxx as c5
        from 
          students3 as ref_1
        where ref_1.ttt !=
-- 1804289383
 ref_1.ttt) as subq_0
  where ((subq_0.c3 LIKE
-- 1900553541
 case when (1=1) then subq_0.c4 else subq_0.c4 end
          ) 
      and (subq_0.c3 is NULL)) 
    and (((1<>1)) 
      or (subq_0.c0 <>
-- 1850952926
 subq_0.c5)))
select  
    subq_2.c2 as c0, 
    subq_2.c1 as c1, 
    subq_1.c1 as c2, 
    subq_2.c0 as c3, 
    nullif(subq_2.c4,
      subq_1.c1) as c4
  from 
    (select  
            ref_2.ttt as c0, 
            (select student_id3 from students)
               as c1, 
            ref_2.ttt as c2
          from 
            students3 as ref_2
          where (1<>1)) as subq_1
      left join (select  
            ref_3.student_id as c0, 
            ref_3.student_id as c1, 
            (select xxxxxxxx from students3)
               as c2, 
            (select student_id from students)
               as c3, 
            ref_3.student_id2 as c4, 
            ref_3.student_id as c5, 
            ref_3.student_id as c6, 
            ref_3.student_id3 as c7
          from 
            students as ref_3
          where (select xxxxxxxx from students3)
               XOR
-- 1026413173
 (select xxxxxxxx from students3)
              ) as subq_2
      on (subq_2.c2 LIKE
-- 1900553541
 subq_2.c3)
  where (case when VALUES
-- 1118520168
(
            subq_1.c2) LIKE
-- 777720504
 subq_2.c7 then subq_2.c4 else subq_2.c4 end
         ||
-- 1738110294
 subq_2.c2) 
    or (subq_2.c4 |
-- 1965421244
 (select xxxxxxxx from students3)
        )
