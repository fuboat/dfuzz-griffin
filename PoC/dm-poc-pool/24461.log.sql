WITH 
jennifer_0 AS (select  
    (select student_id from students)
       as c0, 
    ref_0.student_id2 as c1, 
    ref_0.student_id as c2, 
    ref_0.student_id as c3
  from 
    students as ref_0
  where ref_0.student_id >=
-- 1344993274
 ref_0.student_id), 

jennifer_1 AS (select  
    (select student_id from students)
       as c0, 
    subq_0.c1 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c1 as c4, 
    subq_0.c1 as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7
  from 
    (select  
          case when EXISTS (
              select  
                  ref_2.student_id2 as c0, 
                  ref_1.student_id2 as c1, 
                  41 as c2, 
                  ref_1.student_id2 as c3, 
                  ref_2.student_id as c4, 
                  ref_1.student_id as c5
                from 
                  students as ref_2
                where (EXISTS (
                    select  
                        ref_1.student_id2 as c0, 
                        ref_1.student_id as c1
                      from 
                        students as ref_3
                      where (ref_1.student_id2 LIKE
-- 1588192086
 ref_2.student_id) 
                        and ((ref_2.student_id2 is NULL) 
                          or ((1<>1))))) 
                  or ((1<>1))) then ref_1.student_id else ref_1.student_id end
             as c0, 
          ref_1.student_id2 as c1
        from 
          students as ref_1
        where ref_1.student_id <
-- 201389838
 ref_1.student_id) as subq_0
  where subq_0.c0 <=
-- 1325599258
 subq_0.c0)
select  
    subq_1.c4 as c0
  from 
    (select  
          ref_4.c1 as c0, 
          ref_5.c4 as c1, 
          ref_5.c6 as c2, 
          case when ref_6.c3 <
-- 201389838
 ref_5.c3 then ref_6.c7 else ref_6.c7 end
             as c3, 
          ref_6.c0 as c4, 
          ref_5.c7 as c5
        from 
          jennifer_0 as ref_4
              inner join jennifer_1 as ref_5
              on (((cast(null as DOUBLE) LIKE
-- 1345816050
 ref_5.c3) 
                    and ((ref_4.c2 is NULL) 
                      and ((select student_id from students)
                           LIKE
-- 2063176307
 ref_4.c1))) 
                  or (ref_5.c3 !=
-- 94852791
 ref_5.c6))
            inner join jennifer_1 as ref_6
            on (ref_4.c2 !=
-- 94852791
 ref_5.c6)
        where ref_4.c2 is NULL) as subq_1
  where (subq_1.c2 is not NULL) 
    or (subq_1.c1 is not NULL)
