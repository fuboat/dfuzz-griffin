select  
  3 as c0, 
  subq_0.c0 as c1, 
  subq_2.c5 as c2, 
  subq_0.c4 as c3, 
  subq_2.c6 as c4, 
  case when EXISTS (
      select  
          subq_2.c9 as c0, 
          (select student_id from students)
             as c1
        from 
          students as ref_6
            inner join students as ref_7
            on (((null LIKE
-- 649826567
 (select student_id from students)
                      ) 
                  and ((subq_0.c4 MOD
-- 1440727863
 subq_0.c3) 
                    or ((((((select student_id4 from students3)
                                 LIKE
-- 527271028
 (select ttt from students3)
                                ) 
                            and (((select ttt from students3)
                                   %
-- 498900178
 (select ttt from students3)
                                  ) 
                              or (subq_0.c4 %
-- 1856130939
 (select ttt from students3)
                                  ))) 
                          and ((ref_7.student_id3 XOR
-- 1357195540
 subq_2.c5) 
                            or (subq_0.c4 >
-- 866755776
 null))) 
                        or (subq_0.c4 >
-- 1687332873
 49)) 
                      and (subq_0.c4 /
-- 546500941
 subq_0.c4)))) 
                and (subq_2.c7 &&
-- 140497762
 subq_2.c3))
        where (subq_2.c9 is NULL) 
          or (subq_0.c4 %
-- 1058371774
 subq_0.c3)) then subq_0.c1 else subq_0.c1 end
     as c5, 
  subq_0.c3 as c6
from 
  (select  
          ref_1.student_id4 as c0, 
          ref_2.student_id2 as c1, 
          ref_2.student_id2 as c2, 
          ref_1.student_id4 as c3, 
          VALUES
-- 709248977
(
            ref_1.xxxxxxxx) as c4
        from 
          students3 as ref_0
              left join students3 as ref_1
              on (ref_1.student_id4 >=
-- 418775270
 ref_0.ttt)
            inner join students as ref_2
            on ((1=1))
        where (ref_1.ttt is NULL) 
          or (ref_1.student_id4 is not NULL)) as subq_0
    left join (select  
          subq_1.c4 as c0, 
          subq_1.c2 as c1, 
          subq_1.c2 as c2, 
          subq_1.c5 as c3, 
          subq_1.c4 as c4, 
          subq_1.c6 as c5, 
          66 as c6, 
          subq_1.c4 as c7, 
          subq_1.c3 as c8, 
          subq_1.c4 as c9
        from 
          (select  
                ref_3.student_id as c0, 
                (select student_id3 from students)
                   as c1, 
                ref_3.student_id3 as c2, 
                ref_3.student_id3 as c3, 
                ref_3.student_id as c4, 
                ref_3.student_id3 as c5, 
                ref_3.student_id3 as c6
              from 
                students as ref_3
              where (select ttt from students3)
                   ||
-- 1287256880
 (select student_id4 from students3)
                  ) as subq_1
        where EXISTS (
          select  
              ref_5.student_id as c0, 
              ref_5.student_id as c1, 
              ref_4.student_id2 as c2, 
              ref_4.student_id2 as c3, 
              ref_5.student_id2 as c4, 
              subq_1.c4 as c5, 
              subq_1.c1 as c6, 
              ref_5.student_id2 as c7, 
              subq_1.c1 as c8, 
              subq_1.c5 as c9, 
              ref_4.student_id2 as c10, 
              ref_4.student_id3 as c11, 
              ref_4.student_id as c12, 
              ref_5.student_id as c13, 
              ref_5.student_id as c14, 
              ref_4.student_id2 as c15, 
              subq_1.c0 as c16
            from 
              students as ref_4
                left join students as ref_5
                on ((select ttt from students3)
                       <
-- 1635051986
 (select xxxxxxxx from students3)
                      )
            where ref_4.student_id2 is not NULL)) as subq_2
    on (BIN_TO_UUID
-- 1696109445
(
          subq_0.c4,
          subq_0.c4) !=
-- 36372440
 subq_0.c4)
where case when subq_0.c1 is NULL then subq_0.c4 else subq_0.c4 end
     &
-- 201412843
 null