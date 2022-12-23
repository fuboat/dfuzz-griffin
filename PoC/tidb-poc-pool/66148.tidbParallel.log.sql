select  
  case when ref_3.xxxxxxxx AND
-- 1473144500
 subq_1.c9 then ref_10.ttt else ref_10.ttt end
     as c0, 
  case when (null MOD
-- 1665204916
 ref_9.student_id) 
      or ((((ref_3.xxxxxxxx XOR
-- 553160358
 subq_0.c4) 
            and (subq_1.c9 !=
-- 1315634022
 subq_1.c1)) 
          or (subq_3.c4 is NULL)) 
        and ((EXISTS (
            select  
                subq_1.c7 as c0
              from 
                students3 as ref_15
              where (ref_15.xxxxxxxx !=
-- 336465782
 null) 
                or (((EXISTS (
                      select  
                          subq_3.c13 as c0, 
                          ref_12.student_id3 as c1, 
                          ref_14.student_id2 as c2, 
                          ref_15.ttt as c3, 
                          subq_2.c1 as c4, 
                          subq_3.c7 as c5, 
                          ref_9.student_id2 as c6, 
                          ref_16.student_id as c7, 
                          ref_2.student_id as c8, 
                          subq_1.c4 as c9, 
                          ref_15.ttt as c10, 
                          ref_13.student_id3 as c11, 
                          subq_1.c5 as c12, 
                          ref_15.student_id4 as c13, 
                          ref_15.ttt as c14
                        from 
                          students as ref_16
                        where ref_3.xxxxxxxx <
-- 1037127828
 ref_12.student_id2)) 
                    or ((subq_3.c6 >=
-- 1277849958
 subq_1.c4) 
                      or (subq_4.c0 =
-- 697517721
 subq_1.c9))) 
                  or (subq_1.c9 |
-- 937558955
 (select xxxxxxxx from students3)
                      )))) 
          or (ref_13.student_id is not NULL))) then subq_3.c12 else subq_3.c12 end
     as c1, 
  ref_2.student_id2 as c2, 
  ref_9.student_id2 as c3, 
  subq_4.c0 as c4, 
  ref_12.student_id3 as c5, 
  ref_10.student_id4 as c6, 
  (select ttt from students3)
     as c7
from 
  (select  
            ref_0.student_id as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id3 as c2, 
            ref_0.student_id3 as c3, 
            ref_0.student_id as c4, 
            ref_0.student_id3 as c5, 
            ref_0.student_id2 as c6, 
            ref_0.student_id2 as c7, 
            ref_0.student_id as c8
          from 
            students as ref_0
          where null <=
-- 705178736
 (select xxxxxxxx from students3)
              ) as subq_0
      inner join (select  
            ref_1.student_id4 as c0, 
            (select xxxxxxxx from students3)
               as c1, 
            ref_1.ttt as c2, 
            ref_1.student_id4 as c3, 
            ref_1.ttt as c4, 
            ref_1.student_id4 as c5, 
            ref_1.ttt as c6, 
            ref_1.ttt as c7, 
            21 as c8, 
            ref_1.xxxxxxxx as c9, 
            ref_1.ttt as c10
          from 
            students3 as ref_1
          where ref_1.ttt is NULL) as subq_1
      on (subq_1.c2 <>
-- 1642548899
 subq_0.c5)
    inner join students as ref_2
        right join students3 as ref_3
        on (ref_3.ttt is not NULL)
      inner join (select  
                ref_4.student_id3 as c0, 
                ref_4.student_id as c1
              from 
                students as ref_4
              where ref_4.student_id is NULL) as subq_2
          inner join (select  
                ref_5.student_id as c0, 
                ref_5.student_id3 as c1, 
                ref_5.student_id2 as c2, 
                ref_5.student_id3 as c3, 
                ref_5.student_id as c4, 
                ref_5.student_id2 as c5, 
                ref_5.student_id3 as c6, 
                ref_5.student_id2 as c7, 
                ref_5.student_id3 as c8, 
                ref_5.student_id2 as c9, 
                ref_5.student_id as c10, 
                ref_5.student_id3 as c11, 
                ref_5.student_id3 as c12, 
                ref_5.student_id2 as c13, 
                ref_5.student_id3 as c14, 
                ref_5.student_id as c15, 
                ref_5.student_id3 as c16, 
                ref_5.student_id as c17
              from 
                students as ref_5
              where ref_5.student_id2 is not NULL) as subq_3
          on (((select xxxxxxxx from students3)
                   &&
-- 498777856
 null) 
              or (null ||
-- 1615935710
 null))
        left join (select  
                ref_7.ttt as c0, 
                ref_6.student_id as c1, 
                ref_6.student_id3 as c2
              from 
                students as ref_6
                  right join students3 as ref_7
                  on (ref_7.student_id4 is not NULL)
              where (((((EXISTS (
                          select  
                              ref_8.student_id as c0
                            from 
                              students as ref_8
                            where ref_7.xxxxxxxx LIKE
-- 1900553541
 ref_7.xxxxxxxx)) 
                        or (ref_6.student_id2 XOR
-- 2037770478
 (select ttt from students3)
                            )) 
                      or (ref_6.student_id2 *
-- 1117142618
 ref_7.ttt)) 
                    or ((((1=1)) 
                        and (ref_7.ttt >
-- 1197352298
 ref_6.student_id)) 
                      and (ref_7.ttt *
-- 1713258270
 ref_6.student_id2))) 
                  and (ref_6.student_id2 is not NULL)) 
                or ((1=1))) as subq_4
          left join students as ref_9
              inner join students3 as ref_10
              on ((ref_10.student_id4 is not NULL) 
                  or (ref_10.ttt is NULL))
            left join students as ref_11
                inner join students as ref_12
                on ((select ttt from students3)
                       >
-- 1197352298
 ref_11.student_id3)
              right join students as ref_13
                right join students as ref_14
                on ((select ttt from students3)
                       <=
-- 1494613810
 (select ttt from students3)
                      )
              on ((select ttt from students3)
                     &
-- 939819582
 (select ttt from students3)
                    )
            on ((ref_12.student_id ||
-- 733327814
 ref_14.student_id3) 
                and (ref_10.xxxxxxxx LIKE
-- 1900553541
 ref_10.xxxxxxxx))
          on (ref_10.xxxxxxxx %
-- 572660336
 ref_9.student_id2)
        on (ref_13.student_id3 AND
-- 677870460
 53)
      on (((ref_12.student_id3 is not NULL) 
            and ((ref_3.ttt <>
-- 824272813
 ref_10.xxxxxxxx) 
              or (ref_3.student_id4 LIKE
-- 328298285
 subq_4.c0))) 
          and (((1=1)) 
            and (ref_3.xxxxxxxx %
-- 511702305
 subq_4.c0)))
    on (VALUES
-- 1851329519
(
          ref_3.xxxxxxxx) ||
-- 1747844822
 ref_2.student_id2)
where (subq_4.c1 is not NULL) 
  or (((subq_4.c1 %
-- 149798315
 subq_1.c4) 
      or (case when subq_0.c8 &
-- 752392754
 subq_4.c1 then subq_1.c9 else subq_1.c9 end
           !=
-- 1315634022
 (select xxxxxxxx from students3)
          )) 
    or (null ||
-- 1615935710
 subq_4.c0))