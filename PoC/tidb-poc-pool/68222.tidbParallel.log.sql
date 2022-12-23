select  
  case when subq_0.c5 is NULL then subq_0.c3 else subq_0.c3 end
     as c0, 
  log
-- 439148632
(
    subq_0.c12,
    null) as c1, 
  coalesce((select student_id from students)
      ,
    subq_0.c7) as c2, 
  subq_0.c11 as c3, 
  subq_0.c2 as c4, 
  subq_0.c6 as c5, 
  subq_0.c10 as c6, 
  subq_0.c6 as c7, 
  subq_0.c3 as c8, 
  coalesce(subq_0.c8,
    subq_0.c0) as c9, 
  subq_0.c13 as c10, 
  subq_0.c14 as c11, 
  subq_0.c7 as c12, 
  subq_0.c3 as c13
from 
  (select  
        ref_10.student_id3 as c0, 
        ref_10.student_id as c1, 
        ref_7.student_id3 as c2, 
        ref_7.student_id3 as c3, 
        ref_7.student_id2 as c4, 
        ref_1.student_id as c5, 
        ref_8.student_id2 as c6, 
        ref_10.student_id as c7, 
        ref_6.student_id as c8, 
        ref_4.student_id3 as c9, 
        ref_2.xxxxxxxx as c10, 
        ref_10.student_id2 as c11, 
        ref_2.xxxxxxxx as c12, 
        ref_7.student_id as c13, 
        ref_4.student_id as c14
      from 
        students3 as ref_0
            inner join students as ref_1
                  inner join students3 as ref_2
                  on ((ref_2.ttt <>
-- 1850952926
 ref_2.xxxxxxxx) 
                      or ((select xxxxxxxx from students3)
                           AND
-- 559301039
 ref_2.ttt))
                right join students as ref_3
                  inner join students as ref_4
                  on ((select ttt from students3)
                         |
-- 606199759
 (select xxxxxxxx from students3)
                        )
                on ((ref_2.ttt ^
-- 1968217462
 ref_2.ttt) 
                    or ((((ref_1.student_id is NULL) 
                          or ((ref_2.student_id4 is NULL) 
                            and (ref_2.student_id4 OR
-- 1051858969
 ref_2.ttt))) 
                        or (EXISTS (
                          select  
                              ref_4.student_id3 as c0, 
                              ref_4.student_id2 as c1, 
                              ref_3.student_id as c2, 
                              ref_1.student_id2 as c3, 
                              ref_2.student_id4 as c4
                            from 
                              students3 as ref_5
                            where (1=1)))) 
                      and (ref_2.xxxxxxxx is not NULL)))
              inner join students as ref_6
                right join students as ref_7
                  inner join students as ref_8
                  on (EXISTS (
                      select  
                          ref_7.student_id as c0, 
                          ref_8.student_id2 as c1, 
                          ref_9.student_id4 as c2, 
                          (select student_id3 from students)
                             as c3, 
                          ref_8.student_id2 as c4, 
                          ref_7.student_id2 as c5
                        from 
                          students3 as ref_9
                        where ref_9.student_id4 is not NULL))
                on (((1<>1)) 
                    or (((select xxxxxxxx from students3)
                           OR
-- 959372260
 (select student_id from students)
                          ) 
                      and (((1<>1)) 
                        or ((select xxxxxxxx from students3)
                             MOD
-- 1297893529
 ref_7.student_id2))))
              on (ref_2.ttt *
-- 1409959708
 ref_8.student_id)
            on (ref_0.xxxxxxxx %
-- 572660336
 ref_7.student_id)
          inner join students as ref_10
          on (ref_7.student_id3 >=
-- 1023457753
 ref_2.ttt)
      where ((ref_2.ttt &
-- 939819582
 ref_0.ttt) 
          or (ref_0.xxxxxxxx XOR
-- 553160358
 ref_2.ttt)) 
        or (ref_6.student_id2 >=
-- 150517567
 ref_0.xxxxxxxx)) as subq_0
where subq_0.c12 LIKE
-- 1081174232
 case when (null %
-- 1059961393
 case when subq_0.c10 AND
-- 1387036159
 subq_0.c10 then (select ttt from students3)
             else (select ttt from students3)
             end
          ) 
      or ((select ttt from students3)
           MOD
-- 1175526309
 VALUES
-- 311524657
(
          subq_0.c13)) then subq_0.c12 else subq_0.c12 end
    