WITH 
jennifer_0 AS (select  
    subq_0.c5 as c0, 
    subq_0.c4 as c1, 
    subq_0.c4 as c2, 
    (select xxxxxxxx from students3)
       as c3, 
    subq_0.c0 as c4, 
    subq_0.c4 as c5
  from 
    (select  
          ref_1.xxxxxxxx as c0, 
          ref_0.xxxxxxxx as c1, 
          case when ((select student_id from students)
                   <=
-- 849982271
 37) 
              or (EXISTS (
                select  
                    ref_1.xxxxxxxx as c0, 
                    82 as c1, 
                    ref_0.xxxxxxxx as c2, 
                    ref_1.xxxxxxxx as c3, 
                    ref_1.xxxxxxxx as c4
                  from 
                    students as ref_2
                  where EXISTS (
                    select  
                        ref_1.xxxxxxxx as c0
                      from 
                        students as ref_3
                      where ((1=1)) 
                        and ((ref_3.student_id2 LIKE
-- 42097660
 ref_0.xxxxxxxx) 
                          or (ref_3.student_id3 <>
-- 369871046
 ref_2.student_id3))))) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
             as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_0.xxxxxxxx as c4, 
          ref_1.xxxxxxxx as c5, 
          case when (17 >=
-- 1517725050
 (select student_id from students)
                  ) 
              and ((ref_1.xxxxxxxx is NULL) 
                and (10 LIKE
-- 1903180548
 (select student_id from students)
                    )) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
             as c6, 
          ref_1.xxxxxxxx as c7, 
          ref_1.xxxxxxxx as c8
        from 
          students3 as ref_0
            left join students3 as ref_1
            on (((ref_1.xxxxxxxx is NULL) 
                  or ((select student_id from students)
                       >
-- 1541618460
 (select student_id from students)
                      )) 
                or (ref_0.xxxxxxxx is NULL))
        where 82 LIKE
-- 1903180548
 10) as subq_0
  where subq_0.c2 is not NULL), 

jennifer_1 AS (select  
    ref_4.student_id2 as c0, 
    ref_4.student_id2 as c1, 
    ref_4.student_id3 as c2, 
    ref_4.student_id2 as c3, 
    ref_4.student_id2 as c4, 
    case when ((select student_id from students)
             is NULL) 
        and (((ref_4.student_id2 !=
-- 608852481
 ref_4.student_id2) 
            and (ref_4.student_id3 LIKE
-- 42097660
 (select xxxxxxxx from students3)
                )) 
          and ((ref_4.student_id is NULL) 
            or ((ref_4.student_id2 is NULL) 
              and ((1<>1))))) then ref_4.student_id3 else ref_4.student_id3 end
       as c5, 
    ref_4.student_id as c6, 
    ref_4.student_id as c7, 
    ref_4.student_id2 as c8
  from 
    students as ref_4
  where (select student_id from students)
       >=
-- 1517725050
 ref_4.student_id2)
select  
    ref_9.xxxxxxxx as c0, 
    subq_1.c0 as c1, 
    ref_9.xxxxxxxx as c2, 
    ref_6.c0 as c3, 
    ref_8.c5 as c4, 
    ref_7.c7 as c5, 
    subq_1.c0 as c6
  from 
    (select  
            ref_5.student_id as c0, 
            ref_5.student_id as c1
          from 
            students as ref_5
          where ref_5.student_id2 LIKE
-- 42097660
 cast(null as TEXT)) as subq_1
      inner join jennifer_1 as ref_6
            left join jennifer_1 as ref_7
            on ((select student_id from students)
                   =
-- 2043792559
 ref_6.c4)
          inner join jennifer_0 as ref_8
            right join students3 as ref_9
            on ((select student_id from students)
                   LIKE
-- 42097660
 ref_8.c3)
          on (ref_9.xxxxxxxx is not NULL)
        left join jennifer_0 as ref_10
        on (ref_6.c7 !=
-- 608852481
 ref_6.c4)
      on (ref_8.c3 LIKE
-- 1740528221
 ref_6.c0)
  where ref_7.c5 <>
-- 369871046
 ref_7.c8
