WITH 
jennifer_0 AS (select  
    cast(nullif(subq_0.c0,
      (select student_id from students)
        ) as INT) as c0, 
    subq_0.c1 as c1, 
    (select xxxxxxxx from students3)
       as c2, 
    (select xxxxxxxx from students3)
       as c3, 
    subq_0.c2 as c4, 
    subq_0.c2 as c5, 
    subq_0.c2 as c6, 
    subq_0.c1 as c7, 
    subq_0.c0 as c8, 
    subq_0.c1 as c9, 
    subq_0.c2 as c10, 
    subq_0.c2 as c11, 
    subq_0.c0 as c12, 
    8 as c13, 
    subq_0.c0 as c14, 
    (select student_id3 from students)
       as c15
  from 
    (select  
          case when EXISTS (
              select  
                  ref_5.student_id as c0, 
                  ref_1.xxxxxxxx as c1
                from 
                  students as ref_5
                where (ref_5.student_id !=
-- 581263655
 ref_0.student_id2) 
                  or (((ref_2.student_id <
-- 119031355
 ref_4.student_id) 
                      or (ref_4.student_id3 LIKE
-- 22817733
 ref_3.xxxxxxxx)) 
                    or (EXISTS (
                      select  
                          ref_6.xxxxxxxx as c0, 
                          ref_0.student_id as c1, 
                          ref_5.student_id as c2, 
                          38 as c3, 
                          ref_3.xxxxxxxx as c4, 
                          ref_1.xxxxxxxx as c5
                        from 
                          students3 as ref_6
                        where ((ref_5.student_id2 ==
-- 16949023
 ref_0.student_id) 
                            or ((ref_4.student_id <=
-- 648336313
 (select student_id from students)
                                  ) 
                              or (ref_6.xxxxxxxx LIKE
-- 856007619
 ref_6.xxxxxxxx))) 
                          and (ref_4.student_id2 >
-- 491233950
 ref_0.student_id))))) then (select student_id from students)
               else (select student_id from students)
               end
             as c0, 
          59 as c1, 
          ref_0.student_id2 as c2
        from 
          students as ref_0
              inner join students3 as ref_1
                right join students as ref_2
                  right join students3 as ref_3
                  on (ref_2.student_id ==
-- 16949023
 ref_2.student_id)
                on (ref_2.student_id is not NULL)
              on (ref_0.student_id3 = ref_2.student_id )
            right join students as ref_4
            on (((1=1)) 
                and (ref_4.student_id2 <=
-- 648336313
 ref_0.student_id3))
        where ref_4.student_id2 <
-- 119031355
 ref_0.student_id) as subq_0
  where EXISTS (
    select  
        subq_0.c0 as c0, 
        ref_7.student_id2 as c1, 
        ref_7.student_id3 as c2, 
        ref_7.student_id2 as c3, 
        subq_0.c0 as c4, 
        subq_0.c2 as c5
      from 
        students as ref_7
      where subq_0.c0 is NULL)), 

jennifer_1 AS (select  
    ref_8.xxxxxxxx as c0
  from 
    students3 as ref_8
  where case when (select student_id2 from students)
           is not NULL then 42 else 42 end
       MOD
-- 1557777389
 cast(coalesce((select student_id from students)
        ,
      case when (select student_id from students)
             >
-- 491233950
 case when (select student_id from students)
                 >
-- 491233950
 (select student_id from students)
                 then (select student_id from students)
               else (select student_id from students)
               end
             then QUARTER
-- 992670086
(
          cast(case when ref_8.xxxxxxxx is not NULL then (select student_id from students)
               else (select student_id from students)
               end
             as INT)) else QUARTER
-- 992670086
(
          cast(case when ref_8.xxxxxxxx is not NULL then (select student_id from students)
               else (select student_id from students)
               end
             as INT)) end
        ) as INT))
select  
    case when (1=1) then ref_12.c9 else ref_12.c9 end
       as c0
  from 
    students3 as ref_9
          left join students3 as ref_10
            left join students as ref_11
            on (ref_11.student_id >=
-- 977233336
 ref_11.student_id)
          on (ref_11.student_id LIKE
-- 11775386
 ref_11.student_id)
        left join jennifer_0 as ref_12
        on (EXISTS (
            select  
                ref_13.xxxxxxxx as c0, 
                ref_11.student_id3 as c1, 
                ref_13.xxxxxxxx as c2, 
                ref_13.xxxxxxxx as c3, 
                ref_12.c0 as c4, 
                ref_13.xxxxxxxx as c5, 
                ref_9.xxxxxxxx as c6, 
                ref_10.xxxxxxxx as c7, 
                ref_12.c4 as c8, 
                38 as c9, 
                ref_11.student_id2 as c10, 
                ref_11.student_id3 as c11, 
                ref_10.xxxxxxxx as c12, 
                ref_10.xxxxxxxx as c13, 
                ref_10.xxxxxxxx as c14, 
                (select xxxxxxxx from students3)
                   as c15, 
                ref_13.xxxxxxxx as c16, 
                ref_12.c6 as c17, 
                ref_9.xxxxxxxx as c18
              from 
                students3 as ref_13
              where ref_12.c7 LIKE
-- 22817733
 ref_12.c3))
      left join (select  
            ref_14.c5 as c0, 
            ref_14.c6 as c1, 
            ref_14.c8 as c2, 
            ref_14.c7 as c3
          from 
            jennifer_0 as ref_14
          where ref_14.c6 =
-- 34338460
 ref_14.c14) as subq_1
      on (ref_11.student_id3 = subq_1.c0 )
  where (select student_id from students)
       !=
-- 581263655
 ref_12.c8
