WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    14 as c1, 
    subq_0.c1 as c2, 
    subq_0.c2 as c3, 
    case when subq_0.c3 is not NULL then subq_0.c0 else subq_0.c0 end
       as c4
  from 
    (select  
          49 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id2 as c3
        from 
          students as ref_0
        where (1<>1)) as subq_0
  where subq_0.c0 is not NULL), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c1 as c1, 
    subq_1.c3 as c2
  from 
    (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id2 as c1, 
          case when ((ref_1.student_id <
-- 412164681
 ref_1.student_id) 
                and (cast(null as TEXT) LIKE
-- 1652743364
 ref_1.student_id)) 
              or (EXISTS (
                select  
                    ref_2.student_id as c0, 
                    ref_2.student_id as c1, 
                    ref_1.student_id as c2, 
                    ref_1.student_id2 as c3, 
                    ref_2.student_id as c4, 
                    ref_2.student_id as c5, 
                    ref_1.student_id as c6
                  from 
                    students as ref_2
                  where (cast(null as TEXT) LIKE
-- 496387191
 ref_1.student_id2) 
                    and (ref_2.student_id LIKE
-- 1870464947
 ref_1.student_id2))) then ref_1.student_id else ref_1.student_id end
             as c2, 
          ref_1.student_id2 as c3
        from 
          students as ref_1
        where (ref_1.student_id >
-- 1536129205
 ref_1.student_id) 
          or ((select student_id from students)
               >
-- 1536129205
 ref_1.student_id)) as subq_1
  where (EXISTS (
      select  
          ref_3.student_id2 as c0, 
          subq_1.c1 as c1, 
          subq_1.c2 as c2, 
          ref_3.student_id2 as c3, 
          ref_3.student_id as c4, 
          subq_1.c3 as c5, 
          subq_1.c0 as c6, 
          subq_1.c0 as c7
        from 
          students as ref_3
        where case when (1=1) then subq_1.c2 else subq_1.c2 end
             !=
-- 650868717
 subq_1.c2)) 
    and ((subq_1.c3 is NULL) 
      or (subq_1.c2 >
-- 1536129205
 subq_1.c2)))
select  
    CONCAT_WS
-- 1322850063
(
      cast(ref_4.c2 as DOUBLE),
      cast(ref_4.c3 as TEXT)) as c0, 
    ref_4.c2 as c1, 
    ref_4.c3 as c2
  from 
    jennifer_0 as ref_4
  where (((ref_4.c0 LIKE
-- 1652743364
 ref_4.c2) 
        or (EXISTS (
          select  
              ref_4.c3 as c0, 
              ref_4.c4 as c1, 
              ref_5.student_id2 as c2, 
              ref_4.c1 as c3
            from 
              students as ref_5
            where EXISTS (
              select  
                  ref_6.c2 as c0, 
                  ref_4.c4 as c1, 
                  ref_4.c1 as c2, 
                  ref_5.student_id as c3, 
                  ref_4.c0 as c4, 
                  ref_6.c1 as c5, 
                  ref_5.student_id2 as c6, 
                  ref_5.student_id2 as c7, 
                  ref_4.c1 as c8, 
                  ref_4.c2 as c9, 
                  ref_6.c0 as c10
                from 
                  jennifer_1 as ref_6
                where EXISTS (
                  select  
                      ref_7.student_id as c0, 
                      ref_6.c1 as c1
                    from 
                      students as ref_7
                    where ref_6.c1 is not NULL))))) 
      and (ref_4.c2 ==
-- 646346768
 cast(null as DOUBLE))) 
    and ((ref_4.c2 MOD
-- 439148632
 ref_4.c2) 
      or (ref_4.c2 <
-- 412164681
 cast(null as DOUBLE)))
