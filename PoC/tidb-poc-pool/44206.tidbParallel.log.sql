WITH 
jennifer_0 AS (select  
    ref_2.student_id2 as c0, 
    case when (select xxxxxxxx from students3)
           %
-- 1100661313
 coalesce(null,
          VALUES
-- 1923933022
(
            subq_0.c1)) then subq_0.c3 else subq_0.c3 end
       as c1
  from 
    (select  
            ref_0.student_id as c0, 
            ref_0.student_id as c1, 
            52 as c2, 
            ref_0.student_id as c3, 
            ref_0.student_id2 as c4, 
            ref_0.student_id as c5, 
            ref_0.student_id3 as c6
          from 
            students as ref_0
          where EXISTS (
            select  
                ref_1.student_id4 as c0, 
                (select student_id from students)
                   as c1, 
                60 as c2
              from 
                students3 as ref_1
              where ref_0.student_id2 XOR
-- 1899058025
 ref_1.xxxxxxxx)) as subq_0
      left join students as ref_2
      on (subq_0.c6 is not NULL)
  where ((subq_0.c5 is not NULL) 
      and ((encode
-- 1012354718
(
            (select xxxxxxxx from students3)
              ,
            subq_0.c2) MOD
-- 1707056552
 subq_0.c4) 
        or ((subq_0.c4 ||
-- 107734713
 subq_0.c4) 
          or (ref_2.student_id3 is not NULL)))) 
    and ((select xxxxxxxx from students3)
         |
-- 151519934
 subq_0.c2))
select  
    subq_1.c1 as c0, 
    subq_1.c5 as c1, 
    subq_1.c0 as c2, 
    nullif(78,
      51) as c3, 
    subq_1.c1 as c4
  from 
    (select  
          ref_3.c0 as c0, 
          ref_3.c1 as c1, 
          ref_3.c1 as c2, 
          ref_3.c1 as c3, 
          ref_3.c1 as c4, 
          ref_3.c1 as c5
        from 
          jennifer_0 as ref_3
        where ((1=1)) 
          or (ref_3.c0 <=
-- 1473442062
 ref_3.c1)) as subq_1
  where EXISTS (
    select  
        subq_1.c1 as c0, 
        subq_1.c1 as c1, 
        subq_1.c2 as c2
      from 
        students as ref_4
      where UUID_TO_BIN
-- 914453810
(
          sha1
-- 453630604
(
            subq_1.c2),
          (select ttt from students3)
            ) XOR
-- 1376035217
 (select ttt from students3)
          )
