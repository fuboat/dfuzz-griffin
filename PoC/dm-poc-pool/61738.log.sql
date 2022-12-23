WITH 
jennifer_0 AS (select  
    subq_1.c1 as c0
  from 
    (select  
          case when EXISTS (
              select  
                  subq_0.c6 as c0, 
                  subq_0.c8 as c1, 
                  subq_0.c9 as c2
                from 
                  students as ref_1
                where ((ref_1.student_id3 LIKE
-- 1378516021
 subq_0.c10) 
                    and (ref_1.student_id <
-- 1533915982
 ref_1.student_id3)) 
                  and (((1<>1)) 
                    and (subq_0.c0 LIKE
-- 179389412
 ref_1.student_id3))) then subq_0.c7 else subq_0.c7 end
             as c0, 
          subq_0.c0 as c1
        from 
          (select  
                ref_0.xxxxxxxx as c0, 
                ref_0.xxxxxxxx as c1, 
                (select student_id3 from students)
                   as c2, 
                ref_0.xxxxxxxx as c3, 
                ref_0.xxxxxxxx as c4, 
                ref_0.xxxxxxxx as c5, 
                ref_0.xxxxxxxx as c6, 
                ref_0.xxxxxxxx as c7, 
                ref_0.xxxxxxxx as c8, 
                ref_0.xxxxxxxx as c9, 
                ref_0.xxxxxxxx as c10, 
                ref_0.xxxxxxxx as c11, 
                ref_0.xxxxxxxx as c12
              from 
                students3 as ref_0
              where 21 LIKE
-- 738012627
 70) as subq_0
        where subq_0.c2 >=
-- 2008701130
 subq_0.c2) as subq_1
  where EXISTS (
    select  
        ref_2.student_id2 as c0, 
        subq_1.c0 as c1, 
        subq_1.c0 as c2, 
        ref_2.student_id2 as c3, 
        ref_2.student_id2 as c4, 
        cast(nullif(ref_2.student_id,
          ref_2.student_id3) as INT) as c5, 
        subq_1.c1 as c6, 
        subq_1.c0 as c7, 
        subq_1.c1 as c8, 
        subq_1.c0 as c9, 
        (select xxxxxxxx from students3)
           as c10, 
        93 as c11, 
        (select xxxxxxxx from students3)
           as c12, 
        ref_2.student_id as c13, 
        subq_1.c0 as c14, 
        ref_2.student_id as c15, 
        subq_1.c1 as c16, 
        ref_2.student_id3 as c17, 
        ref_2.student_id2 as c18, 
        ref_2.student_id2 as c19, 
        subq_1.c1 as c20, 
        subq_1.c0 as c21, 
        ref_2.student_id as c22, 
        case when ref_2.student_id3 <>
-- 2004058025
 ref_2.student_id then 78 else 78 end
           as c23, 
        case when ref_2.student_id is not NULL then subq_1.c0 else subq_1.c0 end
           as c24, 
        ref_2.student_id2 as c25
      from 
        students as ref_2
      where ref_2.student_id2 is not NULL))
select  
    subq_2.c1 as c0, 
    ref_12.student_id3 as c1, 
    ref_7.student_id2 as c2, 
    ref_8.c0 as c3, 
    ref_12.student_id3 as c4, 
    ref_10.student_id as c5
  from 
    (select  
              ref_3.xxxxxxxx as c0, 
              ref_3.xxxxxxxx as c1
            from 
              students3 as ref_3
            where (1<>1)) as subq_2
        right join jennifer_0 as ref_4
              left join jennifer_0 as ref_5
              on (ref_5.c0 LIKE
-- 179389412
 (select student_id from students)
                    )
            right join students as ref_6
              right join students as ref_7
                inner join jennifer_0 as ref_8
                on (ref_8.c0 LIKE
-- 1841989042
 ref_8.c0)
              on ((ref_7.student_id3 LIKE
-- 738012627
 ref_6.student_id2) 
                  or ((ref_6.student_id2 =
-- 1276655519
 ref_6.student_id2) 
                    or (ref_7.student_id3 MOD
-- 1075315331
 ref_6.student_id3)))
            on (ref_7.student_id3 <=
-- 1250698524
 ref_6.student_id2)
          left join students3 as ref_9
            left join students as ref_10
            on ((select student_id3 from students)
                   is NULL)
          on (((ref_7.student_id3 LIKE
-- 738012627
 ref_7.student_id2) 
                and (ref_6.student_id2 >
-- 833205535
 ref_7.student_id3)) 
              or (ref_7.student_id3 >
-- 833205535
 ref_10.student_id3))
        on (((((EXISTS (
                    select  
                        ref_6.student_id2 as c0, 
                        subq_2.c1 as c1, 
                        88 as c2, 
                        ref_5.c0 as c3
                      from 
                        jennifer_0 as ref_11
                      where ref_4.c0 is NULL)) 
                  or (ref_7.student_id2 LIKE
-- 738012627
 ref_6.student_id)) 
                and (ref_7.student_id2 =
-- 1276655519
 ref_10.student_id2)) 
              or (ref_6.student_id2 <>
-- 2004058025
 ref_6.student_id2)) 
            and (ref_5.c0 is not NULL))
      inner join students as ref_12
      on (ref_7.student_id =
-- 1276655519
 case when ref_6.student_id LIKE
-- 738012627
 ref_6.student_id3 then ref_12.student_id3 else ref_12.student_id3 end
            )
  where ref_10.student_id >=
-- 2008701130
 ref_7.student_id
