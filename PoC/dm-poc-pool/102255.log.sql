WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          ref_0.student_id as c0, 
          case when (cast(null as DOUBLE) =
-- 1649760492
 ref_0.student_id) 
              or (EXISTS (
                select  
                    ref_1.student_id as c0, 
                    (select student_id2 from students)
                       as c1, 
                    ref_0.student_id2 as c2
                  from 
                    students as ref_1
                  where EXISTS (
                    select  
                        23 as c0
                      from 
                        students as ref_2
                      where ((1=1)) 
                        and (((1=1)) 
                          and ((ref_0.student_id =
-- 1649760492
 ref_1.student_id) 
                            or (ref_2.student_id LIKE
-- 783368690
 ref_1.student_id2)))))) then ref_0.student_id else ref_0.student_id end
             as c1
        from 
          students as ref_0
        where ref_0.student_id is NULL) as subq_0
  where (case when EXISTS (
          select  
              subq_0.c1 as c0, 
              (select student_id2 from students)
                 as c1, 
              ref_3.student_id2 as c2, 
              ref_3.student_id2 as c3, 
              subq_0.c1 as c4, 
              subq_0.c0 as c5, 
              ref_3.student_id as c6, 
              subq_0.c1 as c7, 
              ref_3.student_id2 as c8, 
              subq_0.c1 as c9, 
              (select student_id2 from students)
                 as c10, 
              ref_3.student_id2 as c11, 
              ref_3.student_id2 as c12
            from 
              students as ref_3
            where subq_0.c0 MOD
-- 1967513926
 subq_0.c1) then subq_0.c0 else subq_0.c0 end
         >=
-- 1025202362
 subq_0.c0) 
    and (subq_0.c1 =
-- 1649760492
 subq_0.c1))
select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    67 as c2
  from 
    (select  
          ref_4.student_id as c0
        from 
          students as ref_4
        where cast(null as DOUBLE) !=
-- 1804289383
 ref_4.student_id) as subq_1
  where EXISTS (
    select  
        case when subq_2.c0 LIKE
-- 1350490027
 subq_1.c0 then ref_6.student_id2 else ref_6.student_id2 end
           as c0, 
        subq_2.c5 as c1
      from 
        jennifer_0 as ref_5
              inner join students as ref_6
              on (EXISTS (
                  select  
                      ref_5.c1 as c0, 
                      ref_5.c1 as c1, 
                      ref_6.student_id as c2, 
                      ref_6.student_id2 as c3, 
                      ref_5.c1 as c4, 
                      ref_6.student_id2 as c5, 
                      ref_6.student_id as c6, 
                      subq_1.c0 as c7, 
                      subq_1.c0 as c8
                    from 
                      students as ref_7
                    where ((1=1)) 
                      or ((ref_5.c1 <
-- 1957747793
 ref_6.student_id) 
                        or (ref_5.c1 =
-- 1649760492
 ref_6.student_id))))
            right join students as ref_8
            on (EXISTS (
                select  
                    ref_5.c1 as c0, 
                    (select student_id2 from students)
                       as c1, 
                    ref_8.student_id as c2, 
                    ref_8.student_id2 as c3
                  from 
                    students as ref_9
                  where ((1=1)) 
                    and ((1=1))))
          right join (select  
                ref_10.student_id as c0, 
                ref_10.student_id2 as c1, 
                subq_1.c0 as c2, 
                subq_1.c0 as c3, 
                ref_10.student_id2 as c4, 
                43 as c5, 
                69 as c6
              from 
                students as ref_10
              where subq_1.c0 ==
-- 596516649
 ref_10.student_id) as subq_2
          on (ref_5.c0 = subq_2.c0 )
      where cast(null as DOUBLE) =
-- 1649760492
 subq_2.c2)
