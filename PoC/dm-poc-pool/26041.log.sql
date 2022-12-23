WITH 
jennifer_0 AS (select  
    subq_1.c0 as c0
  from 
    (select  
          case when ((subq_0.c0 LIKE
-- 1870464947
 cast(null as TEXT)) 
                or (((subq_0.c0 <>
-- 1931875017
 subq_0.c0) 
                    and (EXISTS (
                      select  
                          subq_0.c1 as c0, 
                          ref_1.student_id as c1, 
                          subq_0.c0 as c2, 
                          subq_0.c0 as c3, 
                          subq_0.c1 as c4, 
                          subq_0.c0 as c5, 
                          subq_0.c1 as c6, 
                          ref_1.student_id as c7, 
                          ref_1.student_id2 as c8, 
                          ref_1.student_id2 as c9, 
                          82 as c10, 
                          subq_0.c1 as c11, 
                          ref_1.student_id2 as c12, 
                          (select student_id2 from students)
                             as c13
                        from 
                          students as ref_1
                        where EXISTS (
                          select  
                              ref_1.student_id as c0, 
                              subq_0.c0 as c1, 
                              subq_0.c1 as c2, 
                              ref_2.student_id2 as c3, 
                              ref_1.student_id2 as c4, 
                              ref_2.student_id as c5, 
                              ref_1.student_id2 as c6, 
                              subq_0.c0 as c7, 
                              (select student_id2 from students)
                                 as c8, 
                              ref_2.student_id2 as c9, 
                              subq_0.c0 as c10, 
                              subq_0.c0 as c11, 
                              ref_2.student_id as c12, 
                              ref_1.student_id as c13, 
                              ref_2.student_id2 as c14, 
                              subq_0.c1 as c15
                            from 
                              students as ref_2
                            where (ref_1.student_id >=
-- 1500758826
 subq_0.c0) 
                              or (ref_2.student_id2 LIKE
-- 1652743364
 ref_2.student_id))))) 
                  or ((1<>1)))) 
              and ((select student_id2 from students)
                   is not NULL) then subq_0.c1 else subq_0.c1 end
             as c0, 
          subq_0.c1 as c1
        from 
          (select  
                ref_0.student_id as c0, 
                ref_0.student_id2 as c1
              from 
                students as ref_0
              where ref_0.student_id MOD
-- 439148632
 ref_0.student_id) as subq_0
        where subq_0.c0 is NULL) as subq_1
  where case when case when (1<>1) then cast(null as DOUBLE) else cast(null as DOUBLE) end
           =
-- 1519497247
 (select student_id from students)
           then (select student_id from students)
         else (select student_id from students)
         end
       <=
-- 109987193
 cast(nullif(case when (subq_1.c0 is NULL) 
          or (subq_1.c0 LIKE
-- 496387191
 subq_1.c0) then (select student_id from students)
           else (select student_id from students)
           end
        ,
      LEFT
-- 2097599619
(
        cast(case when subq_1.c1 is NULL then case when (1=1) then (select student_id from students)
               else (select student_id from students)
               end
             else case when (1=1) then (select student_id from students)
               else (select student_id from students)
               end
             end
           as DOUBLE),
        cast(case when (cast(null as DOUBLE) >=
-- 1500758826
 cast(null as DOUBLE)) 
            or (cast(null as DOUBLE) >=
-- 1500758826
 (select student_id from students)
                ) then cast(null as DOUBLE) else cast(null as DOUBLE) end
           as DOUBLE))) as DOUBLE)), 

jennifer_1 AS (select  
    case when (subq_2.c0 MOD
-- 439148632
 subq_2.c0) 
        and ((1=1)) then subq_2.c1 else subq_2.c1 end
       as c0, 
    subq_2.c1 as c1, 
    subq_2.c0 as c2
  from 
    (select  
          ref_3.student_id as c0, 
          ref_5.student_id2 as c1
        from 
          students as ref_3
            inner join students as ref_4
                left join students as ref_5
                on (EXISTS (
                    select  
                        (select student_id from students)
                           as c0, 
                        ref_5.student_id2 as c1, 
                        ref_4.student_id2 as c2, 
                        ref_6.student_id as c3, 
                        ref_5.student_id2 as c4, 
                        (select student_id from students)
                           as c5, 
                        ref_5.student_id2 as c6, 
                        ref_4.student_id as c7, 
                        ref_5.student_id2 as c8, 
                        ref_6.student_id2 as c9, 
                        ref_5.student_id2 as c10
                      from 
                        students as ref_6
                      where ref_4.student_id !=
-- 650868717
 ref_4.student_id))
              inner join students as ref_7
              on (ref_5.student_id = ref_7.student_id )
            on (ref_7.student_id LIKE
-- 1870464947
 ref_4.student_id2)
        where EXISTS (
          select  
              ref_4.student_id as c0, 
              ref_8.student_id as c1, 
              ref_8.student_id2 as c2
            from 
              students as ref_8
            where EXISTS (
              select  
                  ref_9.student_id as c0, 
                  ref_7.student_id2 as c1, 
                  ref_7.student_id2 as c2, 
                  ref_8.student_id2 as c3, 
                  ref_4.student_id2 as c4, 
                  ref_5.student_id as c5, 
                  ref_9.student_id2 as c6, 
                  (select student_id2 from students)
                     as c7
                from 
                  students as ref_9
                where cast(null as TEXT) LIKE
-- 1652743364
 ref_3.student_id))) as subq_2
  where subq_2.c0 >
-- 1536129205
 subq_2.c0)
select  
    subq_3.c5 as c0, 
    case when (EXISTS (
          select  
              ref_11.c0 as c0, 
              ref_11.c0 as c1
            from 
              jennifer_0 as ref_11
            where (ref_11.c0 is not NULL) 
              and (((1=1)) 
                and (subq_3.c1 LIKE
-- 1870464947
 subq_3.c6)))) 
        and (subq_3.c11 LIKE
-- 1652743364
 subq_3.c1) then subq_3.c10 else subq_3.c10 end
       as c1, 
    subq_3.c11 as c2, 
    subq_3.c8 as c3, 
    subq_3.c1 as c4, 
    40 as c5, 
    subq_3.c8 as c6, 
    subq_3.c10 as c7, 
    subq_3.c2 as c8, 
    subq_3.c6 as c9, 
    subq_3.c11 as c10
  from 
    (select  
          ref_10.c1 as c0, 
          ref_10.c2 as c1, 
          ref_10.c1 as c2, 
          ref_10.c0 as c3, 
          62 as c4, 
          ref_10.c2 as c5, 
          ref_10.c0 as c6, 
          ref_10.c1 as c7, 
          ref_10.c2 as c8, 
          ref_10.c1 as c9, 
          ref_10.c0 as c10, 
          ref_10.c0 as c11
        from 
          jennifer_1 as ref_10
        where ref_10.c0 is NULL) as subq_3
  where (subq_3.c1 LIKE
-- 1870464947
 subq_3.c9) 
    and (((1=1)) 
      and ((cast(null as DOUBLE) <>
-- 1931875017
 REGEXP_INSTR
-- 169267667
(
            cast(subq_3.c9 as TEXT),
            cast(subq_3.c3 as TEXT))) 
        and ((select student_id from students)
             !=
-- 650868717
 subq_3.c8)))
