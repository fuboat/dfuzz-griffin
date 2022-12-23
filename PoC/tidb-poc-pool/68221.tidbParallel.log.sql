select  
  ref_7.xxxxxxxx as c0, 
  ref_18.student_id as c1
from 
  students3 as ref_0
        inner join (select  
              ref_1.student_id4 as c0, 
              20 as c1, 
              ref_2.student_id2 as c2, 
              (select ttt from students3)
                 as c3, 
              ref_2.student_id2 as c4, 
              ref_2.student_id2 as c5, 
              ref_2.student_id2 as c6, 
              ref_2.student_id3 as c7
            from 
              students3 as ref_1
                inner join students as ref_2
                on ((((ref_1.xxxxxxxx OR
-- 617983534
 ref_2.student_id2) 
                        and (ref_1.xxxxxxxx XOR
-- 941883880
 ref_1.ttt)) 
                      and (ref_1.student_id4 is NULL)) 
                    and ((1=1)))
            where (1<>1)) as subq_0
        on (ref_0.student_id4 = subq_0.c0 )
      right join students as ref_3
            inner join students3 as ref_4
            on ((ref_4.xxxxxxxx /
-- 1635051986
 ref_4.ttt) 
                and (ref_4.ttt |
-- 65934396
 ref_4.ttt))
          left join students as ref_5
          on (ref_4.xxxxxxxx MOD
-- 380591486
 ref_4.ttt)
        inner join students as ref_6
              inner join students3 as ref_7
              on ((ref_7.ttt <=
-- 177459948
 ref_7.xxxxxxxx) 
                  or ((ref_7.student_id4 |
-- 863855284
 ref_6.student_id2) 
                    or ((1=1))))
            left join students as ref_8
            on (ref_6.student_id is not NULL)
          inner join students3 as ref_9
              right join students as ref_10
              on (ref_9.student_id4 = ref_10.student_id )
            inner join students as ref_11
            on (ref_10.student_id3 = ref_11.student_id )
          on ((1=1))
        on (ref_11.student_id MOD
-- 595379851
 ref_6.student_id)
      on ((select ttt from students3)
             OR
-- 444843023
 ref_11.student_id)
    inner join students3 as ref_12
                left join students3 as ref_13
                on ((ref_13.student_id4 ||
-- 1614579988
 ref_12.xxxxxxxx) 
                    or ((null MOD
-- 1420169790
 ref_12.student_id4) 
                      and (ref_13.ttt <
-- 1316840588
 ref_12.ttt)))
              right join students3 as ref_14
              on (ref_14.student_id4 &
-- 613418791
 ref_12.ttt)
            inner join students as ref_15
              left join students as ref_16
              on (((select ttt from students3)
                       <
-- 2045165483
 (select xxxxxxxx from students3)
                      ) 
                  and (ref_16.student_id3 OR
-- 90403228
 (select ttt from students3)
                      ))
            on (ref_13.ttt AND
-- 1010173939
 ref_12.ttt)
          right join students as ref_17
          on ((ref_12.xxxxxxxx <>
-- 2059509848
 ref_15.student_id3) 
              or ((select student_id from students)
                   <=
-- 1909757532
 ref_14.ttt))
        left join students as ref_18
          left join students as ref_19
          on ((select ttt from students3)
                 <=
-- 225040072
 null)
        on (ref_15.student_id2 = ref_19.student_id )
      right join (select  
            ref_20.xxxxxxxx as c0, 
            ref_20.student_id4 as c1, 
            ref_20.xxxxxxxx as c2, 
            ref_20.xxxxxxxx as c3, 
            ref_20.student_id4 as c4, 
            ref_20.student_id4 as c5, 
            80 as c6, 
            ref_20.student_id4 as c7, 
            ref_20.xxxxxxxx as c8, 
            ref_20.student_id4 as c9
          from 
            students3 as ref_20
          where ref_20.ttt &&
-- 1885699776
 ref_20.ttt) as subq_1
      on (((1<>1)) 
          and (ref_14.student_id4 is not NULL))
    on (ref_18.student_id is not NULL)
where ref_19.student_id3 ^
-- 1320235362
 VALUES
-- 1746943939
(
    ref_19.student_id3)