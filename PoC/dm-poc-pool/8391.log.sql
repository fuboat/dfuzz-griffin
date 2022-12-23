WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3
  from 
    (select  
          case when ((ref_0.student_id2 LIKE
-- 896865417
 ref_0.student_id2) 
                or ((1<>1))) 
              and (EXISTS (
                select  
                    ref_1.student_id2 as c0, 
                    ref_1.student_id2 as c1, 
                    ref_0.student_id as c2, 
                    ref_1.student_id2 as c3
                  from 
                    students as ref_1
                  where EXISTS (
                    select  
                        ref_1.student_id2 as c0, 
                        ref_1.student_id2 as c1, 
                        ref_1.student_id2 as c2
                      from 
                        students as ref_2
                      where EXISTS (
                        select  
                            ref_1.student_id as c0, 
                            ref_3.student_id2 as c1, 
                            ref_1.student_id as c2, 
                            54 as c3, 
                            ref_0.student_id as c4, 
                            ref_2.student_id as c5, 
                            (select student_id from students)
                               as c6, 
                            ref_2.student_id2 as c7, 
                            ref_0.student_id as c8, 
                            ref_0.student_id2 as c9, 
                            ref_2.student_id2 as c10, 
                            ref_0.student_id2 as c11, 
                            ref_0.student_id2 as c12, 
                            ref_0.student_id2 as c13, 
                            ref_2.student_id2 as c14, 
                            (select student_id2 from students)
                               as c15, 
                            ref_2.student_id2 as c16, 
                            ref_1.student_id2 as c17, 
                            ref_3.student_id as c18, 
                            ref_2.student_id2 as c19, 
                            ref_3.student_id as c20, 
                            ref_2.student_id as c21
                          from 
                            students as ref_3
                          where ((ref_0.student_id LIKE
-- 972373521
 cast(null as DOUBLE)) 
                              and (ref_3.student_id MOD
-- 1563245814
 ref_2.student_id)) 
                            or (ref_1.student_id is NULL))))) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where ref_0.student_id >=
-- 512099861
 ref_0.student_id) as subq_0
  where ((cast(null as TEXT) LIKE
-- 896865417
 cast(null as TEXT)) 
      or ((1<>1))) 
    and (EXISTS (
      select  
          subq_1.c0 as c0, 
          subq_1.c0 as c1, 
          subq_1.c0 as c2, 
          subq_1.c0 as c3, 
          subq_0.c0 as c4, 
          subq_1.c0 as c5, 
          (select student_id2 from students)
             as c6, 
          subq_1.c0 as c7, 
          subq_1.c0 as c8, 
          subq_1.c0 as c9, 
          subq_0.c0 as c10, 
          subq_0.c0 as c11, 
          subq_0.c0 as c12, 
          subq_1.c0 as c13, 
          subq_1.c0 as c14, 
          subq_1.c0 as c15, 
          92 as c16, 
          subq_1.c0 as c17, 
          subq_1.c0 as c18, 
          subq_1.c0 as c19
        from 
          (select  
                ref_4.student_id2 as c0
              from 
                students as ref_4
              where subq_0.c0 <
-- 1482048668
 ref_4.student_id) as subq_1
        where subq_0.c0 >
-- 639740032
 subq_0.c0))), 

jennifer_1 AS (select  
    subq_2.c3 as c0, 
    subq_2.c2 as c1, 
    (select student_id from students)
       as c2, 
    case when EXISTS (
        select  
            ref_9.student_id as c0, 
            subq_2.c8 as c1, 
            ref_9.student_id as c2, 
            ref_9.student_id as c3, 
            ref_9.student_id2 as c4, 
            subq_2.c9 as c5, 
            ref_9.student_id2 as c6
          from 
            students as ref_9
          where cast(null as DOUBLE) <=
-- 1757294822
 subq_2.c10) then subq_2.c3 else subq_2.c3 end
       as c3, 
    IFNULL
-- 405688852
(
      cast(subq_2.c10 as DOUBLE),
      cast(subq_2.c9 as TEXT)) as c4
  from 
    (select  
          ref_6.student_id as c0, 
          ref_6.student_id2 as c1, 
          ref_6.student_id as c2, 
          ref_5.student_id as c3, 
          ref_5.student_id as c4, 
          ref_6.student_id2 as c5, 
          ref_5.student_id as c6, 
          ref_6.student_id2 as c7, 
          ref_5.student_id as c8, 
          ref_6.student_id2 as c9, 
          ref_6.student_id as c10, 
          ref_5.student_id2 as c11, 
          ref_6.student_id2 as c12, 
          ref_5.student_id as c13, 
          ref_6.student_id2 as c14, 
          ref_6.student_id as c15
        from 
          students as ref_5
            inner join students as ref_6
            on ((((EXISTS (
                      select  
                          (select student_id2 from students)
                             as c0, 
                          ref_6.student_id2 as c1, 
                          ref_5.student_id2 as c2, 
                          ref_7.student_id2 as c3, 
                          ref_5.student_id2 as c4, 
                          ref_5.student_id as c5, 
                          ref_5.student_id as c6, 
                          ref_6.student_id2 as c7, 
                          (select student_id2 from students)
                             as c8
                        from 
                          students as ref_7
                        where ref_5.student_id LIKE
-- 1284920127
 ref_6.student_id2)) 
                    and (ref_5.student_id2 is not NULL)) 
                  or (ref_6.student_id2 LIKE
-- 1111194232
 ref_6.student_id)) 
                or ((select student_id from students)
                     >=
-- 512099861
 ref_5.student_id))
        where EXISTS (
          select  
              ref_8.student_id2 as c0, 
              ref_6.student_id as c1, 
              ref_6.student_id2 as c2, 
              ref_6.student_id as c3, 
              ref_6.student_id as c4, 
              75 as c5
            from 
              students as ref_8
            where ref_8.student_id <=
-- 1757294822
 ref_5.student_id)) as subq_2
  where subq_2.c1 LIKE
-- 896865417
 (select student_id2 from students)
      )
select  
    ref_10.student_id2 as c0, 
    case when ref_10.student_id2 LIKE
-- 1111194232
 ref_10.student_id then (select student_id2 from students)
         else (select student_id2 from students)
         end
       as c1
  from 
    students as ref_10
  where (((ref_10.student_id2 is not NULL) 
        and (ref_10.student_id ==
-- 1070761233
 ref_10.student_id)) 
      or (EXISTS (
        select  
            ref_13.student_id2 as c0, 
            ref_13.student_id as c1, 
            ref_10.student_id as c2, 
            ref_14.student_id2 as c3, 
            ref_14.student_id2 as c4, 
            ref_10.student_id as c5, 
            ref_12.c2 as c6, 
            ref_10.student_id as c7, 
            ref_12.c1 as c8, 
            ref_13.student_id2 as c9, 
            ref_14.student_id2 as c10
          from 
            students as ref_11
              inner join jennifer_0 as ref_12
                  right join students as ref_13
                  on (ref_12.c3 = ref_13.student_id )
                left join students as ref_14
                on (ref_12.c0 !=
-- 564069555
 ref_10.student_id)
              on ((1<>1))
          where ref_13.student_id !=
-- 564069555
 ref_13.student_id))) 
    and (ref_10.student_id2 LIKE
-- 1111194232
 ref_10.student_id)
