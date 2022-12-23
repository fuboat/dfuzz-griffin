select  
  57 as c0
from 
  (select  
        case when (1=1) then subq_0.c0 else subq_0.c0 end
           as c0, 
        case when ((select student_id4 from students3)
                 *
-- 1445681303
 (select xxxxxxxx from students3)
                ) 
            or (((subq_0.c0 is NULL) 
                and ((1=1))) 
              or (((((((1=1)) 
                        and (subq_0.c0 ^
-- 1213052597
 (select student_id4 from students3)
                            )) 
                      or (null |
-- 1373885596
 25)) 
                    and (subq_0.c0 is NULL)) 
                  and (36 OR
-- 1529359239
 (select xxxxxxxx from students3)
                      )) 
                and ((((select student_id from students)
                         &&
-- 1716483198
 subq_0.c0) 
                    or (null &
-- 717449343
 subq_0.c0)) 
                  or ((((1<>1)) 
                      or (EXISTS (
                        select  
                            ref_1.student_id2 as c0, 
                            subq_0.c0 as c1
                          from 
                            students as ref_1
                          where (((ref_1.student_id3 ^
-- 1298038384
 ref_1.student_id) 
                                or ((79 &
-- 499044048
 ref_1.student_id) 
                                  and ((1<>1)))) 
                              and (((25 is not NULL) 
                                  or ((select xxxxxxxx from students3)
                                       <
-- 1205558424
 ref_1.student_id2)) 
                                or (ref_1.student_id2 /
-- 1592031531
 (select student_id4 from students3)
                                    ))) 
                            and (ref_1.student_id2 /
-- 404276040
 subq_0.c0)))) 
                    and (null <
-- 1205558424
 (select student_id4 from students3)
                        ))))) then subq_0.c0 else subq_0.c0 end
           as c1, 
        subq_0.c0 as c2, 
        (select student_id4 from students3)
           as c3, 
        subq_0.c0 as c4, 
        subq_0.c0 as c5, 
        case when (((1=1)) 
              and (EXISTS (
                select  
                    ref_2.student_id as c0, 
                    subq_0.c0 as c1, 
                    ref_2.student_id2 as c2, 
                    subq_0.c0 as c3, 
                    subq_0.c0 as c4, 
                    ref_2.student_id as c5, 
                    70 as c6, 
                    ref_2.student_id2 as c7, 
                    ref_2.student_id2 as c8, 
                    subq_0.c0 as c9
                  from 
                    students as ref_2
                  where (((null ||
-- 1326688194
 (select student_id from students)
                            ) 
                        and (null ^
-- 1269591538
 subq_0.c0)) 
                      or ((EXISTS (
                          select  
                              ref_3.student_id2 as c0, 
                              subq_0.c0 as c1, 
                              ref_3.student_id2 as c2, 
                              ref_3.student_id as c3, 
                              ref_2.student_id3 as c4, 
                              (select student_id from students)
                                 as c5
                            from 
                              students as ref_3
                            where ((1=1)) 
                              and ((1<>1)))) 
                        or (null <=
-- 1153331621
 ref_2.student_id))) 
                    and ((select student_id4 from students3)
                         is NULL)))) 
            or ((1=1)) then (select student_id4 from students3)
             else (select student_id4 from students3)
             end
           as c6, 
        subq_0.c0 as c7, 
        subq_0.c0 as c8, 
        31 as c9, 
        subq_0.c0 as c10, 
        subq_0.c0 as c11, 
        subq_0.c0 as c12, 
        coalesce(subq_0.c0,
          subq_0.c0) as c13, 
        subq_0.c0 as c14, 
        subq_0.c0 as c15, 
        subq_0.c0 as c16, 
        subq_0.c0 as c17, 
        subq_0.c0 as c18
      from 
        (select  
              (select ttt from students3)
                 as c0
            from 
              students as ref_0
            where (1<>1)) as subq_0
      where subq_0.c0 =
-- 1255737938
 subq_0.c0) as subq_1
where ((subq_1.c1 OR
-- 407713850
 subq_1.c0) 
    and (subq_1.c16 is NULL)) 
  or (subq_1.c3 LIKE
-- 1107588842
 case when ((((1<>1)) 
            or (subq_1.c9 =
-- 1514174465
 null)) 
          or (((subq_1.c11 XOR
-- 1857875419
 (select xxxxxxxx from students3)
                  ) 
              or ((subq_1.c5 is not NULL) 
                or (((select ttt from students3)
                       OR
-- 119301607
 (select xxxxxxxx from students3)
                      ) 
                  or (19 AND
-- 1654307224
 subq_1.c1)))) 
            and ((subq_1.c7 |
-- 10314332
 (select student_id from students)
                  ) 
              or (subq_1.c3 ^
-- 273275686
 (select xxxxxxxx from students3)
                  )))) 
        and (EXISTS (
          select  
              subq_1.c18 as c0
            from 
              students as ref_4
                right join students3 as ref_5
                on (EXISTS (
                    select  
                        ref_6.student_id4 as c0, 
                        ref_6.ttt as c1
                      from 
                        students3 as ref_6
                      where ref_5.student_id4 <=
-- 1424395562
 ref_4.student_id))
            where ref_5.xxxxxxxx AND
-- 92418347
 ref_5.xxxxxxxx)) then coalesce((select xxxxxxxx from students3)
          ,
        null) else coalesce((select xxxxxxxx from students3)
          ,
        null) end
      )