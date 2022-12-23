WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id as c0
                from 
                  students as ref_1
                where (ref_0.student_id3 >
-- 1373295401
 ref_1.student_id) 
                  or (((EXISTS (
                        select  
                            ref_1.student_id2 as c0
                          from 
                            students as ref_2
                          where cast(null as TEXT) LIKE
-- 2034280343
 cast(null as TEXT))) 
                      and ((1=1))) 
                    or (((1=1)) 
                      and ((select xxxxxxxx from students3)
                           LIKE
-- 1505648485
 ref_0.student_id)))) then 39 else 39 end
             as c0
        from 
          students as ref_0
        where ref_0.student_id =
-- 346313388
 ref_0.student_id) as subq_0
  where EXISTS (
    select  
        subq_0.c0 as c0
      from 
        students3 as ref_3
            right join students as ref_4
            on (ref_4.student_id2 !=
-- 2031654421
 ref_4.student_id3)
          left join students as ref_5
          on (ref_5.student_id2 >=
-- 1631518120
 ref_4.student_id3)
      where ref_5.student_id <>
-- 227595501
 subq_0.c0))
select  
    subq_1.c1 as c0, 
    subq_1.c4 as c1, 
    subq_1.c6 as c2, 
    35 as c3, 
    case when subq_1.c5 >=
-- 1631518120
 subq_1.c9 then subq_1.c0 else subq_1.c0 end
       as c4, 
    subq_1.c3 as c5, 
    subq_1.c3 as c6
  from 
    (select  
          (select student_id2 from students)
             as c0, 
          ref_6.c4 as c1, 
          case when ref_6.c3 >=
-- 1631518120
 ref_6.c1 then ref_7.student_id else ref_7.student_id end
             as c2, 
          ref_6.c6 as c3, 
          76 as c4, 
          ref_6.c1 as c5, 
          ref_7.student_id as c6, 
          (select student_id3 from students)
             as c7, 
          ref_6.c3 as c8, 
          ref_9.c3 as c9
        from 
          jennifer_0 as ref_6
                inner join students as ref_7
                on ((1=1))
              inner join students as ref_8
              on (ref_7.student_id3 is not NULL)
            inner join jennifer_0 as ref_9
            on (EXISTS (
                select  
                    ref_7.student_id2 as c0, 
                    ref_6.c2 as c1, 
                    (select xxxxxxxx from students3)
                       as c2, 
                    ref_7.student_id as c3, 
                    ref_10.student_id2 as c4, 
                    ref_6.c4 as c5, 
                    ref_7.student_id3 as c6, 
                    ref_6.c4 as c7, 
                    ref_10.student_id as c8
                  from 
                    students as ref_10
                  where ref_6.c4 >
-- 1373295401
 ref_9.c0))
        where ref_8.student_id2 is NULL) as subq_1
  where subq_1.c3 is not NULL
