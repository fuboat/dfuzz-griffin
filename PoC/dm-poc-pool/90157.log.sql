WITH 
jennifer_0 AS (select  
    subq_1.c6 as c0, 
    subq_1.c0 as c1, 
    case when subq_1.c4 <=
-- 670641527
 subq_1.c1 then subq_1.c6 else subq_1.c6 end
       as c2
  from 
    (select  
          subq_0.c0 as c0, 
          case when EXISTS (
              select  
                  subq_0.c0 as c0, 
                  subq_0.c0 as c1, 
                  subq_0.c0 as c2
                from 
                  students as ref_1
                where ref_1.student_id LIKE
-- 139373295
 subq_0.c0) then (select student_id from students)
               else (select student_id from students)
               end
             as c1, 
          subq_0.c0 as c2, 
          subq_0.c0 as c3, 
          subq_0.c0 as c4, 
          subq_0.c0 as c5, 
          subq_0.c0 as c6, 
          case when subq_0.c0 >=
-- 1743906909
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
             as c7
        from 
          (select  
                ref_0.student_id as c0
              from 
                students as ref_0
              where ref_0.student_id2 LIKE
-- 711596411
 ref_0.student_id2) as subq_0
        where subq_0.c0 <>
-- 1147772807
 subq_0.c0) as subq_1
  where ((((subq_1.c2 >=
-- 1743906909
 subq_1.c1) 
          and (subq_1.c1 is NULL)) 
        and ((subq_1.c6 <=
-- 670641527
 subq_1.c0) 
          and ((EXISTS (
              select  
                  subq_1.c7 as c0, 
                  66 as c1
                from 
                  students as ref_2
                where subq_1.c7 MOD
-- 141290804
 subq_1.c2)) 
            and (((select student_id from students)
                   <=
-- 670641527
 subq_1.c7) 
              or (((1<>1)) 
                or (((select student_id from students)
                       is NULL) 
                  or (subq_1.c7 !=
-- 1739824806
 subq_1.c1))))))) 
      or ((subq_1.c1 MOD
-- 141290804
 subq_1.c6) 
        and (subq_1.c5 <
-- 1295020645
 subq_1.c3))) 
    or (case when (select student_id from students)
             is not NULL then cast(null as TEXT) else cast(null as TEXT) end
         LIKE
-- 780157723
 subq_1.c5)), 

jennifer_1 AS (select  
    subq_2.c18 as c0, 
    subq_2.c2 as c1, 
    subq_2.c16 as c2, 
    subq_2.c20 as c3
  from 
    (select  
          ref_3.student_id as c0, 
          (select student_id from students)
             as c1, 
          ref_3.student_id as c2, 
          ref_3.student_id2 as c3, 
          ref_3.student_id as c4, 
          ref_3.student_id as c5, 
          ref_3.student_id2 as c6, 
          ref_3.student_id2 as c7, 
          ref_3.student_id2 as c8, 
          ref_3.student_id2 as c9, 
          ref_3.student_id as c10, 
          ref_3.student_id as c11, 
          (select student_id2 from students)
             as c12, 
          ref_3.student_id2 as c13, 
          ref_3.student_id as c14, 
          ref_3.student_id as c15, 
          ref_3.student_id2 as c16, 
          ref_3.student_id2 as c17, 
          ref_3.student_id2 as c18, 
          ref_3.student_id as c19, 
          ref_3.student_id2 as c20, 
          ref_3.student_id2 as c21, 
          ref_3.student_id as c22, 
          ref_3.student_id as c23, 
          ref_3.student_id2 as c24, 
          ref_3.student_id2 as c25, 
          ref_3.student_id2 as c26
        from 
          students as ref_3
        where ((select student_id from students)
               <=
-- 670641527
 ref_3.student_id) 
          or (ref_3.student_id >
-- 1226673520
 ref_3.student_id)) as subq_2
  where subq_2.c19 !=
-- 1739824806
 subq_2.c1)
select  
    ref_4.c1 as c0
  from 
    jennifer_0 as ref_4
      inner join jennifer_1 as ref_5
        left join students as ref_6
        on (EXISTS (
            select  
                ref_6.student_id2 as c0, 
                ref_6.student_id2 as c1, 
                ref_7.c0 as c2, 
                ref_5.c2 as c3, 
                ref_5.c0 as c4
              from 
                jennifer_1 as ref_7
              where ref_7.c2 LIKE
-- 711596411
 ref_5.c2))
      on (EXISTS (
          select  
              ref_5.c3 as c0, 
              ref_5.c2 as c1, 
              ref_6.student_id as c2, 
              ref_6.student_id2 as c3
            from 
              jennifer_0 as ref_8
            where ref_6.student_id is not NULL))
  where ISNUMERIC
-- 1906358701
(
      cast(ref_5.c2 as TEXT)) =
-- 121806221
 ref_6.student_id
