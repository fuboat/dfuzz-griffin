select  
  ref_10.student_id as c0
from 
  (select  
          (select student_id from students)
             as c0
        from 
          students3 as ref_0
            right join students3 as ref_1
                inner join students3 as ref_2
                on ((((ref_2.ttt %
-- 1856130939
 null) 
                        and (ref_2.student_id4 LIKE
-- 842898927
 ref_2.student_id4)) 
                      and ((1<>1))) 
                    and (ref_2.ttt MOD
-- 1368676368
 ref_1.ttt))
              left join students3 as ref_3
              on (ref_1.xxxxxxxx = ref_3.xxxxxxxx )
            on (ref_3.ttt *
-- 1134550627
 ref_1.xxxxxxxx)
        where ref_1.ttt >=
-- 1915554257
 ref_2.ttt) as subq_0
    inner join (select  
              ref_4.xxxxxxxx as c0, 
              ref_4.ttt as c1, 
              ref_4.ttt as c2
            from 
              students3 as ref_4
            where ref_4.xxxxxxxx =
-- 1687332873
 ref_4.xxxxxxxx) as subq_1
        inner join students as ref_5
                inner join students as ref_6
                on ((((((select student_id from students)
                               is not NULL) 
                          or (null &&
-- 1049783667
 (select ttt from students3)
                              )) 
                        and (EXISTS (
                          select  
                              ref_5.student_id as c0, 
                              ref_5.student_id2 as c1, 
                              ref_7.student_id4 as c2, 
                              ref_7.student_id4 as c3, 
                              ref_7.ttt as c4, 
                              ref_7.xxxxxxxx as c5, 
                              ref_7.xxxxxxxx as c6, 
                              ref_7.student_id4 as c7, 
                              ref_6.student_id3 as c8
                            from 
                              students3 as ref_7
                            where ref_7.xxxxxxxx *
-- 629248671
 ref_7.xxxxxxxx))) 
                      or (((1=1)) 
                        and (ref_5.student_id ||
-- 1365173136
 (select student_id from students)
                            ))) 
                    or ((select ttt from students3)
                         <=
-- 1456549611
 ref_6.student_id2))
              inner join students3 as ref_8
              on (ref_5.student_id = ref_8.student_id4 )
            right join students3 as ref_9
            on ((((ref_8.ttt >=
-- 1915554257
 ref_9.ttt) 
                    or (ref_9.xxxxxxxx !=
-- 1170388403
 ref_6.student_id)) 
                  or ((select ttt from students3)
                       /
-- 350091751
 ref_6.student_id3)) 
                or (ref_9.student_id4 XOR
-- 730268714
 ref_8.xxxxxxxx))
          inner join students as ref_10
                right join students3 as ref_11
                on ((ref_10.student_id3 >
-- 418775270
 ref_10.student_id) 
                    and (ref_10.student_id2 &&
-- 1470490118
 ref_11.ttt))
              right join students3 as ref_12
              on (ref_12.xxxxxxxx %
-- 1615167308
 ref_12.xxxxxxxx)
            left join students3 as ref_13
            on ((select student_id4 from students3)
                   /
-- 785915741
 ref_13.xxxxxxxx)
          on (ref_13.xxxxxxxx &&
-- 939183393
 ref_5.student_id)
        on (ref_9.xxxxxxxx <>
-- 1340756446
 ref_8.student_id4)
      right join (select  
              (select student_id4 from students3)
                 as c0, 
              ref_15.ttt as c1, 
              ref_15.ttt as c2, 
              ref_16.student_id as c3, 
              ref_14.student_id as c4, 
              ref_14.student_id as c5, 
              ref_15.xxxxxxxx as c6, 
              ref_14.student_id as c7
            from 
              students as ref_14
                  left join students3 as ref_15
                  on (ref_14.student_id2 = ref_15.student_id4 )
                inner join students as ref_16
                on (ref_15.ttt OR
-- 1443908254
 ref_15.xxxxxxxx)
            where ref_15.xxxxxxxx |
-- 708956831
 ref_15.xxxxxxxx) as subq_2
        inner join (select  
              ref_17.student_id2 as c0, 
              ref_17.student_id as c1, 
              ref_17.student_id2 as c2, 
              ref_17.student_id as c3, 
              ref_17.student_id2 as c4, 
              ref_17.student_id2 as c5, 
              ref_17.student_id as c6, 
              ref_17.student_id3 as c7, 
              ref_17.student_id as c8, 
              ref_17.student_id3 as c9, 
              ref_17.student_id as c10, 
              ref_17.student_id as c11, 
              ref_17.student_id3 as c12, 
              ref_17.student_id3 as c13, 
              ref_17.student_id2 as c14
            from 
              students as ref_17
            where (ref_17.student_id3 is NULL) 
              and (ref_17.student_id2 |
-- 43768504
 null)) as subq_3
        on ((1=1))
      on (ref_8.xxxxxxxx <=
-- 580149776
 (select student_id4 from students3)
            )
    on (subq_3.c11 <
-- 445810436
 subq_3.c7)
where JSON_QUOTE
-- 1794663852
(
    case when (ref_9.xxxxxxxx AND
-- 1999701161
 subq_2.c6) 
        and (((subq_2.c1 ||
-- 942232734
 subq_2.c2) 
            and ((subq_2.c1 XOR
-- 991156615
 ref_12.ttt) 
              and (ref_6.student_id *
-- 968961127
 ref_13.student_id4))) 
          and (subq_2.c7 LIKE
-- 990687681
 ref_12.xxxxxxxx)) then ref_11.xxxxxxxx else ref_11.xxxxxxxx end
      ) =
-- 866755776
 ref_8.student_id4