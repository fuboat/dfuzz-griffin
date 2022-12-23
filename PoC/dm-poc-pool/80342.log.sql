WITH 
jennifer_0 AS (select  
    ref_0.student_id2 as c0
  from 
    students as ref_0
  where ref_0.student_id <
-- 1963380683
 ref_0.student_id), 

jennifer_1 AS (select  
    ref_1.student_id2 as c0, 
    ref_1.student_id2 as c1, 
    ref_1.student_id2 as c2, 
    (select student_id2 from students)
       as c3, 
    ref_1.student_id2 as c4, 
    ref_1.student_id2 as c5
  from 
    students as ref_1
  where ref_1.student_id >
-- 1659933610
 ref_1.student_id), 

jennifer_2 AS (select  
    subq_3.c0 as c0, 
    subq_1.c1 as c1
  from 
    (select  
            ref_2.student_id2 as c0, 
            (select student_id from students)
               as c1, 
            ref_2.student_id2 as c2, 
            ref_2.student_id2 as c3, 
            ref_2.student_id as c4
          from 
            students as ref_2
          where ref_2.student_id is not NULL) as subq_0
      right join (select  
              ref_3.student_id as c0, 
              ref_3.student_id2 as c1, 
              ref_3.student_id as c2, 
              ref_3.student_id as c3, 
              ref_3.student_id as c4, 
              ref_3.student_id as c5, 
              ref_3.student_id2 as c6, 
              (select student_id2 from students)
                 as c7, 
              ref_3.student_id as c8, 
              ref_3.student_id as c9, 
              ref_3.student_id2 as c10
            from 
              students as ref_3
            where ref_3.student_id >
-- 1659933610
 ref_3.student_id) as subq_1
        inner join (select  
                ref_4.student_id2 as c0, 
                ref_4.student_id as c1, 
                ref_4.student_id as c2, 
                ref_4.student_id2 as c3, 
                7 as c4, 
                ref_4.student_id as c5, 
                ref_4.student_id as c6, 
                ref_4.student_id2 as c7
              from 
                students as ref_4
              where ref_4.student_id is NULL) as subq_2
          left join (select  
                ref_5.student_id2 as c0, 
                ref_5.student_id2 as c1, 
                ref_5.student_id as c2, 
                ref_5.student_id as c3, 
                ref_5.student_id2 as c4, 
                ref_5.student_id2 as c5, 
                ref_5.student_id as c6, 
                ref_5.student_id2 as c7, 
                ref_5.student_id2 as c8, 
                ref_5.student_id as c9
              from 
                students as ref_5
              where EXISTS (
                select  
                    ref_6.student_id2 as c0, 
                    ref_6.student_id2 as c1, 
                    ref_6.student_id2 as c2, 
                    ref_5.student_id2 as c3, 
                    (select student_id from students)
                       as c4
                  from 
                    students as ref_6
                  where ref_5.student_id2 LIKE
-- 1133480685
 ref_6.student_id)) as subq_3
          on (subq_3.c4 is not NULL)
        on (EXISTS (
            select  
                subq_2.c1 as c0, 
                subq_3.c1 as c1, 
                subq_2.c4 as c2, 
                subq_3.c6 as c3
              from 
                students as ref_7
              where (EXISTS (
                  select  
                      (select student_id2 from students)
                         as c0, 
                      ref_8.student_id as c1, 
                      ref_7.student_id as c2
                    from 
                      students as ref_8
                    where subq_2.c5 is NULL)) 
                or (ref_7.student_id2 LIKE
-- 656766367
 subq_3.c8)))
      on (subq_1.c4 LIKE
-- 790685205
 subq_1.c9)
  where subq_0.c1 MOD
-- 193462879
 subq_3.c2)
select  
    subq_4.c3 as c0, 
    subq_4.c4 as c1, 
    subq_4.c2 as c2, 
    subq_4.c4 as c3
  from 
    (select  
          ref_9.student_id as c0, 
          ref_9.student_id as c1, 
          ref_9.student_id as c2, 
          ref_9.student_id2 as c3, 
          ref_9.student_id2 as c4
        from 
          students as ref_9
        where EXISTS (
          select  
              ref_12.c5 as c0, 
              ref_11.c0 as c1, 
              ref_9.student_id as c2, 
              (select student_id2 from students)
                 as c3
            from 
              students as ref_10
                  right join jennifer_0 as ref_11
                  on ((ref_10.student_id <=
-- 732840718
 ref_10.student_id) 
                      or (ref_9.student_id !=
-- 1101902255
 ref_10.student_id))
                right join jennifer_1 as ref_12
                on (ref_11.c0 is not NULL)
            where (ref_9.student_id >=
-- 756459200
 ref_10.student_id) 
              or (((select student_id from students)
                     is not NULL) 
                or ((select student_id from students)
                     is NULL)))) as subq_4
  where subq_4.c2 >=
-- 756459200
 subq_4.c2
