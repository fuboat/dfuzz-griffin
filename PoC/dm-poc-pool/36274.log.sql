WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    case when cast(nullif(case when cast(null as DOUBLE) >=
-- 756459200
 (select student_id from students)
                 then cast(null as DOUBLE) else cast(null as DOUBLE) end
            ,
          case when ((1=1)) 
              and (cast(null as DOUBLE) ==
-- 915666051
 (select student_id from students)
                  ) then (select student_id from students)
               else (select student_id from students)
               end
            ) as DOUBLE) <=
-- 732840718
 (select student_id from students)
           then case when (select student_id from students)
             >
-- 1659933610
 (select student_id from students)
             then subq_0.c0 else subq_0.c0 end
         else case when (select student_id from students)
             >
-- 1659933610
 (select student_id from students)
             then subq_0.c0 else subq_0.c0 end
         end
       as c1
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_1.student_id as c1, 
                  ref_0.student_id as c2, 
                  ref_0.student_id as c3, 
                  ref_1.student_id2 as c4, 
                  ref_1.student_id as c5, 
                  ref_0.student_id as c6, 
                  ref_1.student_id2 as c7, 
                  ref_1.student_id2 as c8, 
                  ref_0.student_id as c9
                from 
                  students as ref_1
                where (EXISTS (
                    select  
                        ref_2.student_id2 as c0, 
                        ref_1.student_id2 as c1, 
                        ref_0.student_id2 as c2, 
                        ref_0.student_id as c3, 
                        ref_1.student_id as c4, 
                        ref_0.student_id as c5, 
                        ref_2.student_id as c6, 
                        5 as c7, 
                        ref_1.student_id as c8, 
                        ref_0.student_id2 as c9, 
                        ref_0.student_id2 as c10, 
                        ref_2.student_id as c11, 
                        ref_1.student_id as c12, 
                        45 as c13, 
                        ref_1.student_id2 as c14, 
                        ref_2.student_id as c15, 
                        ref_1.student_id2 as c16, 
                        ref_2.student_id as c17, 
                        ref_1.student_id2 as c18, 
                        ref_2.student_id as c19
                      from 
                        students as ref_2
                      where ref_1.student_id ==
-- 915666051
 ref_2.student_id)) 
                  or (cast(null as TEXT) LIKE
-- 1133480685
 ref_0.student_id)) then ref_0.student_id2 else ref_0.student_id2 end
             as c0
        from 
          students as ref_0
        where EXISTS (
          select  
              ref_3.student_id2 as c0, 
              ref_0.student_id as c1, 
              ref_0.student_id2 as c2, 
              ref_3.student_id as c3, 
              ref_3.student_id as c4, 
              ref_3.student_id2 as c5, 
              ref_0.student_id2 as c6, 
              43 as c7, 
              ref_0.student_id as c8, 
              ref_3.student_id as c9, 
              ref_0.student_id as c10, 
              ref_0.student_id as c11, 
              ref_3.student_id as c12, 
              ref_3.student_id2 as c13
            from 
              students as ref_3
            where (select student_id from students)
                 >
-- 1659933610
 ref_3.student_id)) as subq_0
  where case when EXISTS (
        select  
            ref_4.student_id as c0, 
            ref_5.student_id2 as c1, 
            87 as c2, 
            subq_0.c0 as c3, 
            ref_5.student_id as c4
          from 
            students as ref_4
              left join students as ref_5
              on (((select student_id from students)
                       is not NULL) 
                  or (EXISTS (
                    select  
                        8 as c0
                      from 
                        students as ref_6
                      where (1<>1))))
          where EXISTS (
            select  
                subq_0.c0 as c0, 
                ref_5.student_id2 as c1, 
                subq_0.c0 as c2, 
                subq_0.c0 as c3, 
                subq_0.c0 as c4, 
                subq_0.c0 as c5
              from 
                students as ref_7
              where ref_5.student_id is NULL)) then cast(null as DOUBLE) else cast(null as DOUBLE) end
       LIKE
-- 790685205
 (select student_id from students)
      )
select  
    subq_1.c1 as c0, 
    subq_1.c0 as c1, 
    subq_1.c1 as c2, 
    case when (subq_1.c1 LIKE
-- 1133480685
 (select student_id from students)
            ) 
        and (ref_8.c0 LIKE
-- 1133480685
 subq_1.c0) then ref_8.c0 else ref_8.c0 end
       as c3, 
    subq_1.c0 as c4, 
    subq_1.c0 as c5, 
    69 as c6, 
    cast(nullif(subq_1.c0,
      cast(coalesce(case when subq_1.c0 >
-- 1659933610
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
          ,
        subq_1.c0) as DOUBLE)) as DOUBLE) as c7, 
    ref_8.c1 as c8
  from 
    jennifer_0 as ref_8
      right join (select  
            ref_9.student_id as c0, 
            ref_9.student_id2 as c1
          from 
            students as ref_9
          where ref_9.student_id =
-- 560838779
 ref_9.student_id) as subq_1
      on (subq_1.c0 >
-- 1659933610
 subq_1.c0)
  where (EXISTS (
      select  
          case when cast(null as DOUBLE) MOD
-- 193462879
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
             as c0, 
          subq_1.c1 as c1, 
          25 as c2, 
          subq_1.c0 as c3, 
          subq_1.c1 as c4, 
          ref_8.c1 as c5
        from 
          jennifer_0 as ref_10
        where subq_1.c0 <
-- 1963380683
 subq_1.c0)) 
    and (subq_1.c1 is not NULL)
