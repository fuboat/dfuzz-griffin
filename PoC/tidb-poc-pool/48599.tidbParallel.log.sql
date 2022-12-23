select  
  subq_1.c1 as c0, 
  subq_1.c0 as c1
from 
  (select  
        case when ref_1.ttt |
-- 1021784812
 ref_5.ttt then subq_0.c0 else subq_0.c0 end
           as c0, 
        ref_1.ttt as c1
      from 
        (select  
                ref_0.student_id as c0
              from 
                students as ref_0
              where ref_0.student_id OR
-- 887077888
 null) as subq_0
          left join students3 as ref_1
              inner join students as ref_2
              on ((1<>1))
            inner join students as ref_3
              inner join students as ref_4
                right join students3 as ref_5
                  right join students as ref_6
                  on ((ref_5.ttt ^
-- 1272796157
 ref_5.xxxxxxxx) 
                      and (ref_5.ttt !=
-- 596516649
 (select xxxxxxxx from students3)
                          ))
                on (ref_4.student_id2 = ref_5.student_id4 )
              on ((((ref_3.student_id3 ||
-- 733327814
 (select ttt from students3)
                          ) 
                      and (ref_5.ttt =
-- 1070575321
 ref_5.ttt)) 
                    or (ref_4.student_id3 is not NULL)) 
                  and (EXISTS (
                    select  
                        ref_4.student_id2 as c0, 
                        ref_4.student_id as c1, 
                        ref_7.ttt as c2, 
                        ref_3.student_id as c3, 
                        ref_7.ttt as c4, 
                        ref_5.ttt as c5, 
                        ref_4.student_id2 as c6
                      from 
                        students3 as ref_7
                      where (1=1))))
            on (ref_1.xxxxxxxx &
-- 317097467
 ref_5.xxxxxxxx)
          on (ref_5.xxxxxxxx /
-- 1909002904
 ref_2.student_id2)
      where VALUES
-- 1822101665
(
          ref_5.student_id4) <=
-- 1238433452
 ref_1.xxxxxxxx) as subq_1
where nullif(nullif(ISNULL
-- 714481123
(
        subq_1.c0),
      nullif((select xxxxxxxx from students3)
          ,
        coalesce(case when (EXISTS (
                select  
                    subq_1.c1 as c0, 
                    subq_1.c0 as c1, 
                    subq_1.c0 as c2
                  from 
                    students as ref_8
                  where ((ref_8.student_id <>
-- 1856669179
 (select xxxxxxxx from students3)
                          ) 
                      and (EXISTS (
                        select  
                            53 as c0, 
                            ref_9.student_id as c1, 
                            ref_8.student_id as c2, 
                            ref_9.student_id2 as c3, 
                            ref_9.student_id2 as c4, 
                            ref_8.student_id as c5, 
                            subq_1.c1 as c6, 
                            subq_1.c0 as c7, 
                            subq_1.c0 as c8
                          from 
                            students as ref_9
                          where ((select xxxxxxxx from students3)
                                 AND
-- 1387036159
 null) 
                            and (subq_1.c1 |
-- 1859031536
 8)))) 
                    and (EXISTS (
                      select  
                          ref_8.student_id2 as c0, 
                          (select student_id4 from students3)
                             as c1, 
                          (select student_id from students)
                             as c2, 
                          ref_8.student_id3 as c3, 
                          ref_8.student_id as c4, 
                          47 as c5, 
                          subq_1.c1 as c6, 
                          subq_1.c1 as c7, 
                          ref_8.student_id3 as c8, 
                          (select student_id4 from students3)
                             as c9, 
                          ref_8.student_id2 as c10, 
                          ref_8.student_id2 as c11, 
                          ref_8.student_id as c12, 
                          99 as c13, 
                          ref_10.student_id as c14, 
                          subq_1.c0 as c15, 
                          subq_1.c0 as c16, 
                          ref_8.student_id as c17, 
                          ref_10.student_id as c18, 
                          ref_8.student_id2 as c19, 
                          subq_1.c1 as c20, 
                          ref_10.student_id2 as c21
                        from 
                          students as ref_10
                        where (subq_1.c1 LIKE
-- 1328104339
 (select ttt from students3)
                              ) 
                          and ((select xxxxxxxx from students3)
                               MOD
-- 1857756970
 null))))) 
              or (subq_1.c0 =
-- 846811127
 subq_1.c1) then null else null end
            ,
          null))),
    (select xxxxxxxx from students3)
      ) <
-- 1450573622
 subq_1.c1