WITH 
jennifer_0 AS (select  
    cast(coalesce(subq_0.c4,
      subq_0.c1) as INT) as c0
  from 
    (select  
          ref_0.student_id2 as c0, 
          27 as c1, 
          ref_0.student_id as c2, 
          (select xxxxxxxx from students3)
             as c3, 
          cast(coalesce(ref_0.student_id2,
            30) as INT) as c4
        from 
          students as ref_0
        where ref_0.student_id LIKE
-- 714109307
 ref_0.student_id) as subq_0
  where subq_0.c2 LIKE
-- 643830323
 subq_0.c3), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1
  from 
    (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id3 as c1, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0
                from 
                  students as ref_2
                where (cast(null as TEXT) LIKE
-- 1679260666
 cast(null as TEXT)) 
                  and (ref_1.student_id3 <=
-- 2035432343
 ref_1.student_id2)) then ref_1.student_id3 else ref_1.student_id3 end
             as c2
        from 
          students as ref_1
        where (ref_1.student_id <>
-- 1614091864
 ref_1.student_id) 
          and ((1=1))) as subq_1
  where ExtractValue
-- 1770498598
(
      cast(subq_1.c2 as INT),
      cast((select xxxxxxxx from students3)
         as TEXT)) !=
-- 68210640
 subq_1.c2), 

jennifer_2 AS (select  
    subq_2.c1 as c0, 
    subq_2.c0 as c1, 
    subq_2.c1 as c2, 
    case when ref_6.student_id2 ==
-- 981416908
 subq_2.c1 then subq_2.c1 else subq_2.c1 end
       as c3
  from 
    students3 as ref_3
      left join (select  
                ref_4.student_id2 as c0, 
                ref_4.student_id as c1
              from 
                students as ref_4
              where ref_4.student_id ==
-- 981416908
 ref_4.student_id) as subq_2
          inner join students as ref_5
          on ((select xxxxxxxx from students3)
                 is NULL)
        left join students as ref_6
          inner join students3 as ref_7
          on (ref_6.student_id2 >=
-- 1999135461
 ref_6.student_id2)
        on ((1<>1))
      on (ref_5.student_id2 MOD
-- 1780411030
 ref_6.student_id3)
  where (1=1))
select  
    subq_3.c0 as c0, 
    subq_3.c0 as c1
  from 
    (select  
            ref_9.xxxxxxxx as c0
          from 
            students3 as ref_8
              left join students3 as ref_9
              on (15 LIKE
-- 714109307
 26)
          where ((1<>1)) 
            or ((select student_id3 from students)
                 is NULL)) as subq_3
      right join (select  
            ref_10.c0 as c0, 
            ref_11.student_id3 as c1, 
            ref_10.c0 as c2, 
            ref_10.c0 as c3, 
            ref_10.c0 as c4, 
            ref_11.student_id3 as c5
          from 
            jennifer_1 as ref_10
              inner join students as ref_11
              on (cast(null as TEXT) LIKE
-- 1679260666
 cast(null as TEXT))
          where (ref_11.student_id2 >=
-- 1999135461
 ref_10.c0) 
            and ((select xxxxxxxx from students3)
                 LIKE
-- 1679260666
 (select xxxxxxxx from students3)
                )) as subq_4
      on (EXISTS (
          select  
              subq_3.c0 as c0, 
              subq_3.c0 as c1
            from 
              jennifer_1 as ref_12
            where EXISTS (
              select  
                  subq_3.c0 as c0, 
                  ref_12.c1 as c1, 
                  37 as c2, 
                  subq_3.c0 as c3, 
                  subq_4.c2 as c4, 
                  ref_12.c1 as c5, 
                  ref_13.student_id as c6, 
                  ref_12.c1 as c7, 
                  subq_3.c0 as c8, 
                  ref_12.c1 as c9, 
                  ref_12.c1 as c10, 
                  subq_3.c0 as c11, 
                  43 as c12, 
                  ref_12.c0 as c13, 
                  subq_3.c0 as c14, 
                  subq_3.c0 as c15, 
                  ref_12.c0 as c16, 
                  subq_4.c2 as c17
                from 
                  students as ref_13
                where (ref_13.student_id2 <
-- 2033231964
 ref_13.student_id2) 
                  and (subq_4.c3 <=
-- 2035432343
 ref_13.student_id))))
  where subq_4.c2 is not NULL
