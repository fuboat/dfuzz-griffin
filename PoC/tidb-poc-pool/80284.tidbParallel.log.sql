select  
  ref_2.ttt as c0, 
  coalesce(ref_1.xxxxxxxx,
    ref_3.xxxxxxxx) as c1, 
  subq_2.c0 as c2, 
  BIN_TO_UUID
-- 202889323
(
    (select student_id4 from students3)
      ,
    ref_9.student_id) as c3, 
  ref_14.student_id4 as c4, 
  ref_5.student_id4 as c5, 
  ref_8.student_id as c6, 
  ref_5.ttt as c7
from 
  (select  
          case when (ref_0.xxxxxxxx *
-- 1016427366
 ref_0.xxxxxxxx) 
              and (ref_0.student_id4 *
-- 884296028
 (select ttt from students3)
                  ) then ref_0.student_id4 else ref_0.student_id4 end
             as c0, 
          (select ttt from students3)
             as c1, 
          ref_0.student_id4 as c2
        from 
          students3 as ref_0
        where ref_0.ttt <=
-- 1793957324
 ref_0.student_id4) as subq_0
    inner join students3 as ref_1
            left join students3 as ref_2
            on (((ref_2.xxxxxxxx =
-- 686215406
 ref_2.xxxxxxxx) 
                  and (ref_2.student_id4 /
-- 1338591351
 ref_1.xxxxxxxx)) 
                or (ref_2.xxxxxxxx &&
-- 1643283209
 ref_1.xxxxxxxx))
          right join students3 as ref_3
          on (ref_1.student_id4 OR
-- 23194568
 ref_3.xxxxxxxx)
        inner join students3 as ref_4
            left join students3 as ref_5
            on ((1=1))
          right join (select  
                ref_6.xxxxxxxx as c0, 
                ref_6.student_id4 as c1, 
                ref_6.ttt as c2, 
                ref_6.student_id4 as c3, 
                ref_6.student_id4 as c4, 
                ref_6.xxxxxxxx as c5, 
                ref_6.ttt as c6, 
                ref_6.student_id4 as c7, 
                ref_6.xxxxxxxx as c8
              from 
                students3 as ref_6
              where (1<>1)) as subq_1
          on (subq_1.c8 ||
-- 1996160755
 subq_1.c4)
        on (((subq_1.c6 &&
-- 58741015
 subq_1.c7) 
              and (ref_5.student_id4 <
-- 568078591
 subq_1.c2)) 
            and ((1=1)))
      inner join (select  
              ref_7.student_id as c0
            from 
              students as ref_7
            where (ref_7.student_id2 is NULL) 
              or (ref_7.student_id2 OR
-- 23194568
 (select xxxxxxxx from students3)
                  )) as subq_2
        inner join students as ref_8
              inner join students as ref_9
                left join students as ref_10
                  inner join students3 as ref_11
                  on (ref_10.student_id is NULL)
                on (ref_10.student_id3 &
-- 1015532009
 ref_11.ttt)
              on (ref_11.xxxxxxxx LIKE
-- 582599982
 ref_11.ttt)
            inner join students3 as ref_12
            on (ref_10.student_id2 = ref_12.student_id4 )
          inner join students as ref_13
            left join students3 as ref_14
            on (ref_14.ttt OR
-- 823839559
 ref_14.xxxxxxxx)
          on (ref_10.student_id = ref_14.student_id4 )
        on (ref_11.ttt LIKE
-- 1253757415
 ref_14.xxxxxxxx)
      on (((ref_3.ttt >
-- 1174060939
 ref_5.student_id4) 
            and (ref_3.xxxxxxxx is not NULL)) 
          or ((1=1)))
    on (((ref_12.ttt ^
-- 643617807
 29) 
          or ((ref_13.student_id MOD
-- 1731282077
 ref_14.ttt) 
            or (((((1=1)) 
                  or (ref_2.xxxxxxxx <=
-- 790102966
 ref_14.ttt)) 
                and (subq_1.c5 >
-- 1874847582
 ref_12.ttt)) 
              or ((ref_4.ttt >=
-- 1501533450
 ref_3.xxxxxxxx) 
                and (((1<>1)) 
                  and ((ref_4.xxxxxxxx >=
-- 596465195
 ref_1.ttt) 
                    and ((((13 <>
-- 1342845040
 ref_11.ttt) 
                          or (((ref_3.ttt OR
-- 412097364
 ref_3.ttt) 
                              and (ref_2.ttt >=
-- 1501533450
 subq_1.c0)) 
                            or ((1<>1)))) 
                        and (ref_4.ttt OR
-- 363238199
 ref_9.student_id)) 
                      and (ref_5.ttt is not NULL)))))))) 
        and (ref_12.xxxxxxxx /
-- 2029489547
 ref_3.xxxxxxxx))
where VALUES
-- 1806033534
(
    ref_5.ttt) LIKE
-- 1033857018
 subq_1.c5