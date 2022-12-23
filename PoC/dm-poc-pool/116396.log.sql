WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c1 as c1
  from 
    (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.xxxxxxxx as c2
        from 
          students3 as ref_0
        where EXISTS (
          select  
              ref_1.xxxxxxxx as c0, 
              ref_1.xxxxxxxx as c1, 
              ref_0.xxxxxxxx as c2, 
              ref_0.xxxxxxxx as c3, 
              ref_1.xxxxxxxx as c4
            from 
              students3 as ref_1
            where ((1<>1)) 
              and ((89 !=
-- 2003003746
 23) 
                or ((select student_id from students)
                     =
-- 1324077956
 (select student_id from students)
                    )))) as subq_0
  where subq_0.c0 LIKE
-- 192637183
 (select xxxxxxxx from students3)
      ), 

jennifer_1 AS (select  
    subq_1.c5 as c0, 
    case when subq_1.c6 is NULL then subq_1.c6 else subq_1.c6 end
       as c1, 
    subq_1.c1 as c2
  from 
    (select  
          ref_2.student_id3 as c0, 
          case when (EXISTS (
                select  
                    ref_3.student_id as c0, 
                    ref_3.student_id2 as c1, 
                    ref_3.student_id2 as c2, 
                    ref_2.student_id2 as c3, 
                    ref_3.student_id2 as c4, 
                    ref_2.student_id as c5, 
                    ref_3.student_id3 as c6, 
                    ref_2.student_id2 as c7, 
                    ref_3.student_id3 as c8, 
                    ref_2.student_id2 as c9, 
                    ref_3.student_id as c10, 
                    ref_2.student_id3 as c11, 
                    (select student_id from students)
                       as c12, 
                    ref_3.student_id2 as c13, 
                    ref_3.student_id as c14, 
                    ref_3.student_id as c15, 
                    41 as c16, 
                    (select xxxxxxxx from students3)
                       as c17, 
                    ref_3.student_id2 as c18, 
                    36 as c19, 
                    ref_2.student_id3 as c20
                  from 
                    students as ref_3
                  where ref_3.student_id3 LIKE
-- 1981102053
 ref_3.student_id3)) 
              and ((select xxxxxxxx from students3)
                   LIKE
-- 1051523268
 (select student_id from students)
                  ) then ref_2.student_id2 else ref_2.student_id2 end
             as c1, 
          (select xxxxxxxx from students3)
             as c2, 
          ref_2.student_id2 as c3, 
          ref_2.student_id as c4, 
          ref_2.student_id3 as c5, 
          ref_2.student_id3 as c6, 
          ref_2.student_id as c7, 
          ref_2.student_id3 as c8
        from 
          students as ref_2
        where (select xxxxxxxx from students3)
             LIKE
-- 192637183
 (select xxxxxxxx from students3)
            ) as subq_1
  where EXISTS (
    select  
        subq_1.c3 as c0, 
        ref_4.xxxxxxxx as c1, 
        subq_1.c2 as c2, 
        subq_1.c1 as c3, 
        subq_1.c1 as c4, 
        ref_4.xxxxxxxx as c5, 
        ref_4.xxxxxxxx as c6, 
        subq_1.c6 as c7, 
        (select student_id3 from students)
           as c8
      from 
        students3 as ref_4
      where subq_1.c4 =
-- 1324077956
 subq_1.c3))
select  
    subq_2.c1 as c0, 
    subq_2.c2 as c1, 
    case when subq_2.c2 <
-- 1365098300
 subq_2.c2 then subq_2.c0 else subq_2.c0 end
       as c2
  from 
    (select  
          ref_9.c0 as c0, 
          ref_6.c1 as c1, 
          ref_8.student_id3 as c2
        from 
          students3 as ref_5
              right join jennifer_1 as ref_6
                right join students as ref_7
                on (ref_6.c0 >=
-- 1957450176
 ref_6.c0)
              on ((ref_5.xxxxxxxx LIKE
-- 1051523268
 ref_6.c0) 
                  and (ref_5.xxxxxxxx LIKE
-- 1051523268
 ref_6.c1))
            left join students as ref_8
                inner join jennifer_0 as ref_9
                on (ref_9.c0 LIKE
-- 1051523268
 ref_8.student_id)
              inner join jennifer_1 as ref_10
              on (ref_8.student_id = ref_10.c0 )
            on (ref_8.student_id3 <=
-- 1926623451
 ref_6.c0)
        where ref_10.c1 <>
-- 222401407
 50) as subq_2
  where (1<>1)
