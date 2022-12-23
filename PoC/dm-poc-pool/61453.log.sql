WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0
  from 
    (select  
          ref_0.xxxxxxxx as c0, 
          case when EXISTS (
              select  
                  ref_1.xxxxxxxx as c0, 
                  ref_1.xxxxxxxx as c1, 
                  ref_1.xxxxxxxx as c2, 
                  ref_1.xxxxxxxx as c3, 
                  ref_0.xxxxxxxx as c4, 
                  ref_0.xxxxxxxx as c5, 
                  ref_1.xxxxxxxx as c6, 
                  ref_1.xxxxxxxx as c7, 
                  ref_0.xxxxxxxx as c8, 
                  ref_0.xxxxxxxx as c9
                from 
                  students3 as ref_1
                where ((80 ==
-- 1229177716
 98) 
                    or (ref_1.xxxxxxxx LIKE
-- 1033116079
 ref_0.xxxxxxxx)) 
                  or (((1=1)) 
                    or ((select student_id from students)
                         LIKE
-- 344557993
 (select student_id from students)
                        ))) then 3 else 3 end
             as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.xxxxxxxx as c3
        from 
          students3 as ref_0
        where (1<>1)) as subq_0
  where (subq_0.c1 MOD
-- 809912876
 subq_0.c1) 
    and (subq_0.c1 <=
-- 1472862414
 case when subq_0.c1 <=
-- 1472862414
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
        ))
select  
    ref_9.c0 as c0, 
    (select xxxxxxxx from students3)
       as c1, 
    ref_9.c0 as c2, 
    ref_9.c0 as c3, 
    ref_7.student_id2 as c4, 
    ref_3.xxxxxxxx as c5
  from 
    (select  
              (select student_id2 from students)
                 as c0, 
              ref_2.xxxxxxxx as c1, 
              ref_2.xxxxxxxx as c2, 
              ref_2.xxxxxxxx as c3, 
              ref_2.xxxxxxxx as c4, 
              ref_2.xxxxxxxx as c5, 
              ref_2.xxxxxxxx as c6, 
              ref_2.xxxxxxxx as c7, 
              ref_2.xxxxxxxx as c8, 
              ref_2.xxxxxxxx as c9, 
              ref_2.xxxxxxxx as c10, 
              ref_2.xxxxxxxx as c11, 
              ref_2.xxxxxxxx as c12, 
              ref_2.xxxxxxxx as c13
            from 
              students3 as ref_2
            where (select student_id from students)
                 ==
-- 1229177716
 (select student_id from students)
                ) as subq_1
        inner join students3 as ref_3
        on ((ref_3.xxxxxxxx is NULL) 
            and (subq_1.c6 LIKE
-- 1331803208
 subq_1.c0))
      right join students3 as ref_4
            left join students as ref_5
              left join students as ref_6
                left join students as ref_7
                on (((select student_id3 from students)
                         is not NULL) 
                    and ((select student_id from students)
                         <>
-- 595066676
 ref_7.student_id3))
              on (EXISTS (
                  select distinct 
                      (select student_id2 from students)
                         as c0, 
                      ref_8.student_id3 as c1, 
                      ref_6.student_id as c2
                    from 
                      students as ref_8
                    where (select xxxxxxxx from students3)
                         LIKE
-- 1033116079
 (select xxxxxxxx from students3)
                        ))
            on (ref_5.student_id2 <>
-- 595066676
 ref_5.student_id3)
          right join jennifer_0 as ref_9
          on ((1=1))
        inner join students3 as ref_10
        on (ref_10.xxxxxxxx LIKE
-- 1033116079
 ref_10.xxxxxxxx)
      on (((ref_7.student_id >
-- 1350541593
 ref_7.student_id2) 
            or ((ref_5.student_id MOD
-- 809912876
 ref_6.student_id) 
              and ((cast(null as TEXT) LIKE
-- 1331803208
 ref_5.student_id3) 
                or (ref_5.student_id LIKE
-- 107786069
 subq_1.c7)))) 
          or (ref_5.student_id3 =
-- 203161106
 ref_9.c0))
  where 95 >=
-- 1549581347
 ref_6.student_id2
