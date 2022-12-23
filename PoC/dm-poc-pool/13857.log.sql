WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.student_id3 as c0, 
                  ref_0.student_id as c1
                from 
                  students as ref_1
                where (ref_1.student_id2 >=
-- 590599678
 ref_0.student_id3) 
                  and ((ref_0.student_id is NULL) 
                    or ((select xxxxxxxx from students3)
                         LIKE
-- 1314186085
 ref_0.student_id2))) then ref_0.student_id2 else ref_0.student_id2 end
             as c0
        from 
          students as ref_0
        where ref_0.student_id2 is NULL) as subq_0
  where subq_0.c0 is not NULL), 

jennifer_1 AS (select  
    subq_2.c3 as c0, 
    cast(coalesce(subq_2.c1,
      subq_2.c1) as INT) as c1
  from 
    (select  
          subq_1.c8 as c0, 
          subq_1.c9 as c1, 
          subq_1.c12 as c2, 
          subq_1.c10 as c3, 
          subq_1.c10 as c4, 
          subq_1.c7 as c5
        from 
          (select  
                ref_2.student_id2 as c0, 
                ref_2.student_id3 as c1, 
                ref_2.student_id as c2, 
                ref_2.student_id2 as c3, 
                ref_2.student_id3 as c4, 
                ref_2.student_id3 as c5, 
                ref_2.student_id as c6, 
                ref_2.student_id as c7, 
                ref_2.student_id2 as c8, 
                ref_2.student_id2 as c9, 
                ref_2.student_id2 as c10, 
                ref_2.student_id as c11, 
                ref_2.student_id3 as c12, 
                ref_2.student_id3 as c13, 
                ref_2.student_id3 as c14, 
                38 as c15, 
                ref_2.student_id2 as c16, 
                ref_2.student_id3 as c17, 
                ref_2.student_id as c18, 
                ref_2.student_id2 as c19
              from 
                students as ref_2
              where (1<>1)) as subq_1
        where (1=1)) as subq_2
  where (select student_id from students)
       =
-- 1568445176
 REGEXP_INSTR
-- 1192072480
(
      cast(case when subq_2.c3 <>
-- 1270447231
 subq_2.c4 then IFNULL
-- 566572873
(
          cast((select xxxxxxxx from students3)
             as TEXT),
          cast(subq_2.c0 as INT)) else IFNULL
-- 566572873
(
          cast((select xxxxxxxx from students3)
             as TEXT),
          cast(subq_2.c0 as INT)) end
         as TEXT),
      cast(subq_2.c0 as INT)))
select  
    (select xxxxxxxx from students3)
       as c0, 
    subq_3.c0 as c1, 
    subq_3.c1 as c2, 
    subq_3.c1 as c3, 
    subq_3.c2 as c4, 
    subq_3.c2 as c5, 
    case when cast(null as TEXT) LIKE
-- 1037400008
 cast(null as TEXT) then subq_3.c1 else subq_3.c1 end
       as c6, 
    subq_3.c3 as c7, 
    subq_3.c4 as c8, 
    case when subq_3.c1 !=
-- 701568990
 subq_3.c4 then subq_3.c2 else subq_3.c2 end
       as c9
  from 
    (select  
          ref_4.c0 as c0, 
          ref_4.c0 as c1, 
          cast(coalesce(ref_6.student_id2,
            ref_6.student_id) as INT) as c2, 
          ref_3.c0 as c3, 
          ref_6.student_id3 as c4
        from 
          jennifer_0 as ref_3
            right join jennifer_0 as ref_4
              right join jennifer_1 as ref_5
                right join students as ref_6
                on ((1<>1))
              on ((cast(null as TEXT) LIKE
-- 1037400008
 cast(null as TEXT)) 
                  and (ref_5.c1 is not NULL))
            on (EXISTS (
                select  
                    ref_5.c1 as c0, 
                    (select xxxxxxxx from students3)
                       as c1
                  from 
                    students as ref_7
                  where ref_7.student_id3 >=
-- 590599678
 ref_7.student_id2))
        where ref_3.c0 MOD
-- 63043340
 ref_4.c0) as subq_3
  where subq_3.c0 is not NULL
