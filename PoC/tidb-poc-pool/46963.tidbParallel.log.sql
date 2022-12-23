select  
  ref_16.student_id2 as c0, 
  ref_18.student_id4 as c1, 
  ref_14.student_id3 as c2, 
  ref_11.student_id3 as c3, 
  ref_11.student_id2 as c4, 
  (select student_id2 from students)
     as c5, 
  ref_2.student_id as c6
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.ttt as c1, 
          ref_0.ttt as c2, 
          case when ref_0.xxxxxxxx %
-- 1191428862
 ref_0.xxxxxxxx then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
             as c3, 
          ref_0.student_id4 as c4, 
          ref_0.student_id4 as c5, 
          ref_0.student_id4 as c6, 
          ref_0.ttt as c7, 
          (select student_id3 from students)
             as c8, 
          ref_0.student_id4 as c9, 
          ref_0.xxxxxxxx as c10, 
          ref_0.xxxxxxxx as c11, 
          ref_0.xxxxxxxx as c12, 
          ref_0.student_id4 as c13, 
          ref_0.xxxxxxxx as c14
        from 
          students3 as ref_0
        where (EXISTS (
            select  
                ref_0.xxxxxxxx as c0
              from 
                students3 as ref_1
              where ref_0.student_id4 is not NULL)) 
          or ((1=1))) as subq_0
    inner join students as ref_2
          inner join students as ref_3
              right join students as ref_4
                  left join students as ref_5
                  on (null |
-- 1838059441
 (select ttt from students3)
                        )
                left join students3 as ref_6
                  inner join students as ref_7
                  on (ref_7.student_id3 !=
-- 1277744496
 ref_7.student_id2)
                on (ref_5.student_id2 <
-- 1564682684
 ref_6.ttt)
              on (ref_6.xxxxxxxx !=
-- 983913488
 ref_4.student_id)
            inner join students as ref_8
            on ((ref_6.xxxxxxxx MOD
-- 5814191
 ref_6.ttt) 
                and (ref_6.xxxxxxxx %
-- 1191428862
 ref_6.xxxxxxxx))
          on ((EXISTS (
                select  
                    ref_3.student_id2 as c0, 
                    ref_6.ttt as c1, 
                    ref_8.student_id2 as c2, 
                    ref_7.student_id as c3
                  from 
                    students3 as ref_9
                  where (select student_id from students)
                       is not NULL)) 
              or (ref_6.xxxxxxxx >
-- 2044835613
 ref_6.xxxxxxxx))
        left join students as ref_10
            right join students as ref_11
            on (ref_10.student_id2 = ref_11.student_id )
          inner join students as ref_12
            inner join students3 as ref_13
                right join students as ref_14
                on (ref_14.student_id3 /
-- 1535406671
 ref_13.ttt)
              right join students3 as ref_15
                  inner join students as ref_16
                  on (((ref_16.student_id3 is not NULL) 
                        or (ref_16.student_id2 is not NULL)) 
                      and ((1<>1)))
                inner join students3 as ref_17
                on (ref_15.student_id4 = ref_17.student_id4 )
              on (ref_17.student_id4 ^
-- 2131390628
 ref_17.xxxxxxxx)
            on (ref_12.student_id2 = ref_13.student_id4 )
          on (ref_13.ttt <=
-- 966482116
 ref_15.ttt)
        on (ref_2.student_id3 is NULL)
      inner join students3 as ref_18
      on ((1=1))
    on ((ref_15.xxxxxxxx is NULL) 
        or ((ref_15.xxxxxxxx >=
-- 37100227
 subq_0.c4) 
          and (ref_13.ttt XOR
-- 1960840507
 (select xxxxxxxx from students3)
              )))
where ref_7.student_id2 *
-- 1560170322
 case when VALUES
-- 1403667873
(
        subq_0.c3) ||
-- 1090924387
 case when ref_17.xxxxxxxx <>
-- 708139051
 ref_5.student_id3 then ref_17.ttt else ref_17.ttt end
         then ref_13.xxxxxxxx else ref_13.xxxxxxxx end
    