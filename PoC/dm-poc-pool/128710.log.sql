WITH 
jennifer_0 AS (select  
    subq_1.c3 as c0, 
    cast(coalesce(subq_1.c3,
      subq_1.c4) as INT) as c1, 
    subq_1.c0 as c2, 
    4 as c3, 
    subq_1.c2 as c4
  from 
    (select  
          subq_0.c0 as c0, 
          subq_0.c3 as c1, 
          subq_0.c2 as c2, 
          subq_0.c2 as c3, 
          subq_0.c2 as c4, 
          subq_0.c1 as c5
        from 
          (select  
                ref_1.student_id2 as c0, 
                ref_0.student_id3 as c1, 
                ref_1.student_id as c2, 
                ref_1.student_id as c3, 
                (select xxxxxxxx from students3)
                   as c4
              from 
                students as ref_0
                  inner join students as ref_1
                  on (ref_1.student_id is not NULL)
              where EXISTS (
                select  
                    ref_0.student_id2 as c0, 
                    ref_1.student_id2 as c1
                  from 
                    students3 as ref_2
                  where ref_0.student_id2 >=
-- 1384361023
 ref_1.student_id3)) as subq_0
        where (1=1)) as subq_1
  where subq_1.c0 is NULL), 

jennifer_1 AS (select  
    subq_3.c0 as c0, 
    subq_3.c0 as c1
  from 
    (select  
          case when EXISTS (
              select  
                  ref_4.xxxxxxxx as c0
                from 
                  students3 as ref_4
                where EXISTS (
                  select  
                      ref_4.xxxxxxxx as c0, 
                      ref_5.student_id3 as c1, 
                      ref_5.student_id3 as c2, 
                      ref_4.xxxxxxxx as c3, 
                      ref_4.xxxxxxxx as c4, 
                      2 as c5, 
                      ref_5.student_id as c6, 
                      ref_5.student_id2 as c7, 
                      subq_2.c13 as c8, 
                      subq_2.c17 as c9, 
                      ref_4.xxxxxxxx as c10, 
                      subq_2.c15 as c11, 
                      (select student_id from students)
                         as c12, 
                      ref_4.xxxxxxxx as c13, 
                      subq_2.c2 as c14, 
                      subq_2.c11 as c15
                    from 
                      students as ref_5
                    where (ref_4.xxxxxxxx LIKE
-- 1714315568
 subq_2.c9) 
                      or ((1<>1)))) then 33 else 33 end
             as c0
        from 
          (select  
                ref_3.student_id2 as c0, 
                ref_3.student_id as c1, 
                ref_3.student_id2 as c2, 
                ref_3.student_id2 as c3, 
                ref_3.student_id2 as c4, 
                ref_3.student_id3 as c5, 
                ref_3.student_id as c6, 
                20 as c7, 
                ref_3.student_id as c8, 
                ref_3.student_id3 as c9, 
                ref_3.student_id as c10, 
                ref_3.student_id as c11, 
                ref_3.student_id2 as c12, 
                ref_3.student_id as c13, 
                (select xxxxxxxx from students3)
                   as c14, 
                ref_3.student_id2 as c15, 
                ref_3.student_id3 as c16, 
                ref_3.student_id as c17
              from 
                students as ref_3
              where ref_3.student_id3 <>
-- 1256552284
 ref_3.student_id) as subq_2
        where (subq_2.c15 is not NULL) 
          or (subq_2.c2 ==
-- 1515669434
 subq_2.c9)) as subq_3
  where (case when (subq_3.c0 LIKE
-- 1550507216
 cast(null as TEXT)) 
          or (subq_3.c0 is not NULL) then (select student_id from students)
           else (select student_id from students)
           end
         MOD
-- 1721809036
 subq_3.c0) 
    or ((subq_3.c0 MOD
-- 1721809036
 subq_3.c0) 
      or (subq_3.c0 LIKE
-- 822733903
 subq_3.c0)))
select  
    ref_6.student_id3 as c0, 
    ref_6.student_id2 as c1, 
    case when (EXISTS (
          select  
              (select xxxxxxxx from students3)
                 as c0, 
              ref_7.c1 as c1, 
              ref_7.c1 as c2, 
              ref_6.student_id2 as c3, 
              ref_7.c1 as c4, 
              ref_6.student_id2 as c5, 
              ref_7.c1 as c6, 
              ref_7.c0 as c7, 
              ref_6.student_id3 as c8, 
              (select xxxxxxxx from students3)
                 as c9
            from 
              jennifer_1 as ref_7
            where ref_6.student_id3 >=
-- 1384361023
 ref_6.student_id2)) 
        and (ref_6.student_id MOD
-- 1721809036
 ref_6.student_id) then ref_6.student_id3 else ref_6.student_id3 end
       as c2
  from 
    students as ref_6
  where ((((ref_6.student_id3 >=
-- 1384361023
 ref_6.student_id2) 
          and (ref_6.student_id is not NULL)) 
        or ((select student_id from students)
             LIKE
-- 822733903
 ref_6.student_id3)) 
      or ((ref_6.student_id3 MOD
-- 1721809036
 ref_6.student_id2) 
        and (ref_6.student_id2 <
-- 885085380
 ref_6.student_id3))) 
    or ((1<>1))
