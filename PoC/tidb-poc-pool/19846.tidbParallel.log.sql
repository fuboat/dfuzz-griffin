select  
  ref_4.xxxxxxxx as c0, 
  ref_19.ttt as c1, 
  ref_1.student_id4 as c2
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.ttt as c1
          from 
            students3 as ref_0
          where (1<>1)) as subq_0
      right join students3 as ref_1
          inner join students3 as ref_2
          on (ref_2.xxxxxxxx <=
-- 619290071
 ref_2.xxxxxxxx)
        left join students as ref_3
          left join students3 as ref_4
            left join students as ref_5
                left join students as ref_6
                  left join students3 as ref_7
                  on (ref_7.ttt OR
-- 1010528946
 ref_6.student_id2)
                on ((ref_5.student_id2 is NULL) 
                    and ((1=1)))
              inner join students3 as ref_8
              on (ref_5.student_id = ref_8.student_id4 )
            on (ref_8.ttt is NULL)
          on (ref_3.student_id = ref_5.student_id )
        on (ref_8.xxxxxxxx ^
-- 1388391521
 ref_1.ttt)
      on ((ref_2.student_id4 MOD
-- 2002495425
 ref_1.student_id4) 
          or (ref_4.ttt *
-- 1409959708
 null))
    inner join students as ref_9
          inner join students3 as ref_10
              inner join students as ref_11
                inner join students3 as ref_12
                on (ref_11.student_id3 MOD
-- 2004504234
 ref_12.xxxxxxxx)
              on ((1<>1))
            inner join students3 as ref_13
            on (ref_11.student_id XOR
-- 1983228458
 ref_11.student_id)
          on (((ref_9.student_id2 &
-- 1474612399
 ref_10.xxxxxxxx) 
                and (ref_12.ttt >=
-- 201690613
 null)) 
              or (ref_9.student_id3 LIKE
-- 1380171692
 ref_13.ttt))
        right join students as ref_14
          inner join students3 as ref_15
                inner join students3 as ref_16
                on (ref_15.xxxxxxxx <=
-- 619290071
 ref_16.xxxxxxxx)
              inner join students as ref_17
              on (ref_16.student_id4 = ref_17.student_id )
            inner join students3 as ref_18
              left join students3 as ref_19
              on ((ref_19.ttt AND
-- 78012497
 ref_18.xxxxxxxx) 
                  and (ref_19.xxxxxxxx !=
-- 2145174067
 ref_18.student_id4))
            on (ref_16.ttt = ref_19.ttt )
          on (ref_14.student_id3 = ref_16.student_id4 )
        on ((1<>1))
      left join (select  
            ref_20.student_id as c0, 
            ref_20.student_id3 as c1, 
            ref_20.student_id as c2, 
            ref_20.student_id3 as c3, 
            ref_20.student_id as c4, 
            ref_20.student_id as c5
          from 
            students as ref_20
          where null &&
-- 1330573317
 ref_20.student_id2) as subq_1
      on (ref_19.ttt is NULL)
    on (subq_0.c1 is not NULL)
where (ref_19.xxxxxxxx !=
-- 2145174067
 ref_5.student_id3) 
  or ((EXISTS (
      select  
          ref_23.student_id3 as c0, 
          ref_8.student_id4 as c1, 
          ref_24.ttt as c2, 
          ref_26.xxxxxxxx as c3, 
          ref_8.ttt as c4, 
          ref_2.ttt as c5, 
          subq_0.c1 as c6, 
          ref_12.student_id4 as c7, 
          ref_12.xxxxxxxx as c8
        from 
          students3 as ref_21
              inner join students as ref_22
              on (ref_21.student_id4 = ref_22.student_id )
            inner join students as ref_23
              right join students3 as ref_24
                inner join students3 as ref_25
                  inner join students3 as ref_26
                  on (ref_7.xxxxxxxx XOR
-- 1001089438
 ref_25.xxxxxxxx)
                on (((ref_14.student_id3 >=
-- 1137949908
 ref_7.student_id4) 
                      and (ref_26.ttt %
-- 1914544919
 ref_19.xxxxxxxx)) 
                    and (ref_18.xxxxxxxx LIKE
-- 12260289
 ref_11.student_id2))
              on (ref_23.student_id2 = ref_26.student_id4 )
            on ((ref_5.student_id3 =
-- 846811127
 null) 
                or ((1=1)))
        where ((1=1)) 
          and (((EXISTS (
                select  
                    ref_14.student_id3 as c0, 
                    ref_13.student_id4 as c1
                  from 
                    students as ref_27
                  where ref_13.ttt /
-- 771151432
 ref_9.student_id)) 
              and (ref_14.student_id /
-- 1605908235
 46)) 
            or ((ref_21.xxxxxxxx OR
-- 309198987
 ref_12.xxxxxxxx) 
              and ((ref_12.xxxxxxxx %
-- 1632621729
 ref_1.xxxxxxxx) 
                and (ref_21.xxxxxxxx <>
-- 1237379107
 ref_24.ttt)))))) 
    and (VALUES
-- 1777322269
(
        ref_12.xxxxxxxx) is NULL))