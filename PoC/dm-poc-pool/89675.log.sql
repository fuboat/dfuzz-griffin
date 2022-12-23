WITH 
jennifer_0 AS (select  
    ROUND
-- 1844934008
(
      cast((select xxxxxxxx from students3)
         as TEXT)) as c0
  from 
    (select  
          ref_0.student_id2 as c0
        from 
          students as ref_0
            inner join students3 as ref_1
            on (ref_0.student_id >=
-- 936679497
 ref_0.student_id2)
        where ref_0.student_id2 !=
-- 518591703
 ref_0.student_id3) as subq_0
  where (subq_0.c0 is not NULL) 
    and (((subq_0.c0 =
-- 769003968
 (select student_id from students)
            ) 
        and (subq_0.c0 <
-- 1374193635
 subq_0.c0)) 
      and ((1<>1)))), 

jennifer_1 AS (select  
    subq_1.c4 as c0, 
    subq_1.c3 as c1, 
    cast(nullif(93,
      subq_1.c2) as INT) as c2, 
    subq_1.c15 as c3, 
    case when subq_1.c13 is NULL then subq_1.c8 else subq_1.c8 end
       as c4, 
    subq_1.c6 as c5, 
    subq_1.c1 as c6, 
    subq_1.c1 as c7, 
    subq_1.c11 as c8
  from 
    (select  
          (select xxxxxxxx from students3)
             as c0, 
          ref_2.student_id2 as c1, 
          ref_2.student_id as c2, 
          ref_2.student_id2 as c3, 
          ref_2.student_id as c4, 
          ref_2.student_id as c5, 
          ref_2.student_id2 as c6, 
          ref_2.student_id as c7, 
          (select student_id3 from students)
             as c8, 
          ref_2.student_id3 as c9, 
          ref_2.student_id as c10, 
          ref_2.student_id3 as c11, 
          ref_2.student_id as c12, 
          IDENT_INCR
-- 1654516394
(
            cast(ref_2.student_id2 as INT)) as c13, 
          ref_2.student_id2 as c14, 
          case when EXISTS (
              select  
                  ref_3.student_id2 as c0, 
                  (select student_id3 from students)
                     as c1, 
                  ref_3.student_id as c2, 
                  ref_3.student_id as c3, 
                  ref_2.student_id2 as c4, 
                  ref_2.student_id as c5, 
                  (select student_id from students)
                     as c6, 
                  ref_2.student_id3 as c7, 
                  ref_2.student_id as c8, 
                  ref_3.student_id2 as c9, 
                  (select student_id from students)
                     as c10, 
                  24 as c11, 
                  ref_3.student_id3 as c12, 
                  ref_3.student_id3 as c13, 
                  (select xxxxxxxx from students3)
                     as c14, 
                  ref_2.student_id3 as c15, 
                  ref_3.student_id3 as c16, 
                  ref_2.student_id as c17, 
                  ref_2.student_id as c18, 
                  ref_3.student_id3 as c19, 
                  ref_3.student_id3 as c20
                from 
                  students as ref_3
                where (ref_3.student_id3 is NULL) 
                  and (cast(null as TEXT) LIKE
-- 1652682755
 cast(null as TEXT))) then ref_2.student_id3 else ref_2.student_id3 end
             as c15, 
          ref_2.student_id2 as c16, 
          ref_2.student_id2 as c17, 
          ref_2.student_id as c18, 
          ref_2.student_id3 as c19
        from 
          students as ref_2
        where ((EXISTS (
              select  
                  ref_2.student_id2 as c0, 
                  ref_2.student_id3 as c1
                from 
                  students as ref_4
                where (1<>1))) 
            and ((select xxxxxxxx from students3)
                 LIKE
-- 1882987503
 ref_2.student_id2)) 
          or ((1<>1))) as subq_1
  where EXISTS (
    select  
        (select student_id3 from students)
           as c0, 
        subq_1.c15 as c1, 
        ref_5.student_id3 as c2, 
        99 as c3, 
        3 as c4, 
        ref_5.student_id as c5
      from 
        students as ref_5
      where (subq_1.c8 <
-- 1374193635
 subq_1.c1) 
        or (subq_1.c19 >=
-- 936679497
 51)))
select  
    OCTET_LENGTH
-- 232852748
(
      cast(case when (subq_2.c0 >=
-- 936679497
 ref_7.c5) 
          and ((1=1)) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         as TEXT)) as c0, 
    SUBSTRING
-- 469996255
(
      cast((select xxxxxxxx from students3)
         as TEXT)) as c1, 
    UPPER
-- 526169505
(
      cast((select xxxxxxxx from students3)
         as TEXT)) as c2, 
    (select student_id from students)
       as c3, 
    subq_2.c1 as c4, 
    subq_2.c0 as c5, 
    ref_7.c1 as c6, 
    subq_2.c0 as c7, 
    ref_7.c1 as c8, 
    subq_2.c1 as c9, 
    (select xxxxxxxx from students3)
       as c10, 
    ref_7.c4 as c11, 
    (select xxxxxxxx from students3)
       as c12, 
    subq_2.c1 as c13, 
    ref_7.c6 as c14, 
    ref_7.c6 as c15
  from 
    (select  
            ref_6.c4 as c0, 
            ref_6.c6 as c1
          from 
            jennifer_1 as ref_6
          where ref_6.c5 >
-- 2043228135
 ref_6.c2) as subq_2
      inner join jennifer_1 as ref_7
      on ((cast(null as TEXT) LIKE
-- 1652682755
 cast(null as TEXT)) 
          and (ref_7.c7 is not NULL))
  where cast(coalesce(2,
      ref_7.c2) as INT) <=
-- 70562248
 ref_7.c0
