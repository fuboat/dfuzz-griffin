WITH 
jennifer_0 AS (select  
    ref_1.xxxxxxxx as c0
  from 
    (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id as c1
          from 
            students as ref_0
          where (1<>1)) as subq_0
      right join students3 as ref_1
          inner join students as ref_2
              left join students as ref_3
              on ((1<>1))
            inner join students3 as ref_4
                left join students as ref_5
                on (ref_5.student_id2 MOD
-- 1365180540
 ref_5.student_id3)
              inner join students3 as ref_6
              on ((1=1))
            on (ref_2.student_id =
-- 596516649
 ref_5.student_id3)
          on (ref_1.student_id4 = ref_5.student_id )
        right join (select  
              ref_7.xxxxxxxx as c0, 
              ref_7.student_id4 as c1
            from 
              students3 as ref_7
            where EXISTS (
              select  
                  ref_7.xxxxxxxx as c0, 
                  ref_7.student_id4 as c1, 
                  ref_8.xxxxxxxx as c2, 
                  ref_8.xxxxxxxx as c3, 
                  ref_8.xxxxxxxx as c4, 
                  ref_8.student_id4 as c5, 
                  ref_8.student_id4 as c6
                from 
                  students3 as ref_8
                where (1<>1))) as subq_1
        on (ref_6.student_id4 = subq_1.c1 )
      on (subq_0.c1 = subq_1.c1 )
  where (ref_3.student_id2 <>
-- 1649760492
 ref_2.student_id) 
    and (ref_1.student_id4 !=
-- 1804289383
 ref_4.student_id4)), 

jennifer_1 AS (select  
    subq_2.c1 as c0, 
    subq_2.c0 as c1, 
    subq_2.c1 as c2, 
    subq_2.c1 as c3, 
    subq_2.c1 as c4, 
    (select student_id2 from students)
       as c5, 
    55 as c6
  from 
    (select  
          ref_15.xxxxxxxx as c0, 
          ref_10.student_id2 as c1
        from 
          students as ref_9
                inner join students as ref_10
                on (ref_9.student_id2 = ref_10.student_id )
              right join students as ref_11
              on (ref_9.student_id = ref_11.student_id )
            inner join students3 as ref_12
              inner join students3 as ref_13
                left join students as ref_14
                  left join students3 as ref_15
                  on (ref_14.student_id >=
-- 1350490027
 ref_15.student_id4)
                on (ref_15.student_id4 is NULL)
              on (ref_12.student_id4 = ref_14.student_id )
            on (ref_13.student_id4 is NULL)
        where ref_14.student_id3 !=
-- 1804289383
 ref_11.student_id2) as subq_2
  where subq_2.c1 >=
-- 1350490027
 subq_2.c1), 

jennifer_2 AS (select  
    ref_19.student_id4 as c0, 
    ref_22.student_id2 as c1, 
    ref_22.student_id2 as c2, 
    ref_16.student_id as c3, 
    subq_3.c1 as c4, 
    ref_22.student_id as c5, 
    ref_24.student_id as c6
  from 
    students as ref_16
                inner join students3 as ref_17
                on ((ref_17.student_id4 is NULL) 
                    or ((1=1)))
              left join students3 as ref_18
                  right join students3 as ref_19
                  on (ref_18.student_id4 <>
-- 1649760492
 ref_19.student_id4)
                inner join students3 as ref_20
                on (ref_18.student_id4 = ref_20.student_id4 )
              on ((ref_16.student_id3 is NULL) 
                  and (EXISTS (
                    select  
                        ref_16.student_id as c0, 
                        ref_20.student_id4 as c1, 
                        ref_16.student_id2 as c2, 
                        ref_19.xxxxxxxx as c3, 
                        ref_16.student_id2 as c4, 
                        ref_16.student_id as c5
                      from 
                        students as ref_21
                      where ref_18.student_id4 ==
-- 1189641421
 ref_21.student_id3)))
            left join students as ref_22
            on ((ref_19.xxxxxxxx LIKE
-- 1967513926
 ref_19.xxxxxxxx) 
                or (ref_17.student_id4 ==
-- 1189641421
 ref_19.student_id4))
          right join students as ref_23
              inner join students as ref_24
              on (ref_23.student_id3 is not NULL)
            inner join students as ref_25
              left join students as ref_26
              on (ref_25.student_id >
-- 1025202362
 ref_26.student_id)
            on (ref_23.student_id2 is not NULL)
          on ((ref_16.student_id ==
-- 1189641421
 ref_25.student_id3) 
              or (ref_25.student_id !=
-- 1804289383
 ref_16.student_id2))
        inner join students as ref_27
            inner join students as ref_28
            on ((ref_28.student_id2 ==
-- 1189641421
 (select student_id4 from students3)
                    ) 
                and ((1=1)))
          inner join students3 as ref_29
          on ((ref_27.student_id3 MOD
-- 1365180540
 ref_28.student_id3) 
              or (ref_27.student_id3 LIKE
-- 1102520059
 ref_29.xxxxxxxx))
        on (ref_22.student_id3 <=
-- 719885386
 ref_26.student_id)
      left join (select  
            ref_30.student_id4 as c0, 
            ref_30.xxxxxxxx as c1, 
            (select student_id3 from students)
               as c2, 
            ref_30.xxxxxxxx as c3, 
            ref_30.xxxxxxxx as c4, 
            ref_30.xxxxxxxx as c5
          from 
            students3 as ref_30
          where (1=1)) as subq_3
      on (ref_20.student_id4 = subq_3.c0 )
  where ref_26.student_id3 !=
-- 1804289383
 subq_3.c2)
select  
    ref_40.student_id4 as c0, 
    ref_31.student_id4 as c1, 
    ref_39.xxxxxxxx as c2, 
    ref_35.xxxxxxxx as c3
  from 
    students3 as ref_31
        inner join students as ref_32
          inner join students as ref_33
          on (ref_32.student_id is not NULL)
        on (ref_32.student_id LIKE
-- 1102520059
 ref_31.xxxxxxxx)
      inner join students3 as ref_34
        inner join students3 as ref_35
                  right join students3 as ref_36
                  on ((EXISTS (
                        select  
                            ref_37.xxxxxxxx as c0, 
                            ref_35.student_id4 as c1, 
                            ref_35.student_id4 as c2, 
                            33 as c3, 
                            ref_37.xxxxxxxx as c4, 
                            ref_35.xxxxxxxx as c5, 
                            ref_36.xxxxxxxx as c6, 
                            ref_37.xxxxxxxx as c7, 
                            ref_37.student_id4 as c8
                          from 
                            students3 as ref_37
                          where ref_37.xxxxxxxx LIKE
-- 1967513926
 ref_35.xxxxxxxx)) 
                      and ((ref_36.student_id4 <=
-- 719885386
 ref_36.student_id4) 
                        and (((select student_id from students)
                               <
-- 424238335
 ref_35.student_id4) 
                          or (EXISTS (
                            select  
                                ref_38.c2 as c0, 
                                ref_38.c3 as c1, 
                                ref_38.c5 as c2, 
                                ref_35.student_id4 as c3, 
                                (select student_id4 from students3)
                                   as c4, 
                                ref_36.student_id4 as c5, 
                                ref_38.c2 as c6, 
                                ref_36.xxxxxxxx as c7, 
                                ref_36.student_id4 as c8, 
                                ref_35.student_id4 as c9, 
                                ref_38.c5 as c10, 
                                ref_36.student_id4 as c11, 
                                ref_38.c0 as c12
                              from 
                                jennifer_2 as ref_38
                              where ref_38.c0 <
-- 424238335
 ref_38.c2)))))
                inner join students3 as ref_39
                on (ref_36.xxxxxxxx LIKE
-- 1967513926
 (select xxxxxxxx from students3)
                      )
              inner join students3 as ref_40
              on (((ref_35.student_id4 <
-- 424238335
 ref_40.student_id4) 
                    or (ref_36.xxxxxxxx LIKE
-- 1967513926
 ref_35.xxxxxxxx)) 
                  or ((1<>1)))
            right join students3 as ref_41
            on (ref_36.student_id4 <
-- 424238335
 ref_35.student_id4)
          right join jennifer_2 as ref_42
            inner join students3 as ref_43
              inner join jennifer_1 as ref_44
              on (ref_44.c2 >=
-- 1350490027
 ref_44.c6)
            on (ref_44.c4 <=
-- 719885386
 ref_44.c4)
          on (ref_35.xxxxxxxx LIKE
-- 2044897763
 ref_44.c5)
        on (82 <
-- 424238335
 ref_34.student_id4)
      on (ref_40.student_id4 LIKE
-- 783368690
 (select student_id from students)
            )
  where (EXISTS (
      select  
          (select student_id4 from students3)
             as c0, 
          ref_42.c1 as c1, 
          ref_46.student_id3 as c2, 
          ref_34.student_id4 as c3, 
          ref_47.xxxxxxxx as c4, 
          ref_39.xxxxxxxx as c5, 
          ref_32.student_id3 as c6, 
          ref_41.xxxxxxxx as c7, 
          ref_47.student_id4 as c8, 
          ref_32.student_id3 as c9, 
          ref_39.xxxxxxxx as c10, 
          ref_41.xxxxxxxx as c11, 
          case when ((ref_40.student_id4 >
-- 1025202362
 ref_40.student_id4) 
                or (EXISTS (
                  select  
                      ref_34.xxxxxxxx as c0, 
                      (select student_id from students)
                         as c1, 
                      ref_40.xxxxxxxx as c2, 
                      ref_40.xxxxxxxx as c3
                    from 
                      students as ref_48
                    where (1<>1)))) 
              or (ref_42.c6 ==
-- 1189641421
 ref_45.student_id2) then ref_41.xxxxxxxx else ref_41.xxxxxxxx end
             as c12
        from 
          students as ref_45
            right join students as ref_46
              inner join students3 as ref_47
              on (ref_42.c2 =
-- 596516649
 (select student_id from students)
                    )
            on (ref_39.xxxxxxxx is not NULL)
        where (1<>1))) 
    and ((EXISTS (
        select  
            ref_44.c2 as c0, 
            ref_35.xxxxxxxx as c1, 
            ref_40.student_id4 as c2, 
            ref_31.xxxxxxxx as c3, 
            ref_40.student_id4 as c4, 
            ref_44.c4 as c5, 
            ref_36.xxxxxxxx as c6, 
            ref_40.student_id4 as c7, 
            21 as c8
          from 
            jennifer_1 as ref_49
              inner join jennifer_2 as ref_50
              on ((ref_41.xxxxxxxx LIKE
-- 1967513926
 ref_41.xxxxxxxx) 
                  or (ref_49.c0 =
-- 596516649
 ref_39.student_id4))
          where ref_42.c3 LIKE
-- 783368690
 ref_50.c5)) 
      and (((1<>1)) 
        and (ref_34.student_id4 ==
-- 1189641421
 ref_40.student_id4)))
